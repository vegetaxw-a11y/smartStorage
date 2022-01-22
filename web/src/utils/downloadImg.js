export const downloadImage = (imgsrc, name) => { //下载图片地址和图片名
    var file = new FileReader();
    file.setAttribute("crossOrigin", "anonymous");
    file.onload = function() {
        var canvas = document.createElement("canvas");
        canvas.width = file.width;
        canvas.height = file.height;
        var context = canvas.getContext("2d");
        context.drawImage(file, 0, 0, file.width, file.height);
        var url = canvas.toDataURL("image/png"); //得到图片的base64编码数据

        var a = document.createElement("a"); // 生成一个a元素
        var event = new MouseEvent("click"); // 创建一个单击事件
        a.download = name || "photo"; // 设置图片名称
        a.href = url; // 将生成的URL设置为a.href属性
        a.dispatchEvent(event); // 触发a的单击事件
    };
    file.src = imgsrc;
}