Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364044;
	b=qujLuaPPHtPBJ3nM0sAMl/eqRC9wMbwHC6p3jbafvZ+9sURnWIqw62vZFhQpI4kwGYPJ
	 cyUx6SFTVe5cexW0fOf3Y4DiqVEWbS8qU4vsA4hLAsO0CfN0kg4Nl2yK0bz6QNED843Zj
	 B154dR7BDPfLwR+QAzTxOat2S3/TihRrqLDWBOwMkBxcNYk8S9+AtD9uJKhph5qSD8Fcj
	 Wq9WfiscLrb3aJQyb0wYCTWW7Tb+eQxbsLo9GOE7pCPQ8GGbmy3IgAGT6zBWvp33EbIUB
	 4icRRzRusqMktyOI2IVDw183G/HpjtreFqZato7QGe9kTowpaw05EycErxvo7d1DGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4JXOs/gFZzdCn2EjlCzN9OM3QZLIzgHrsylD7rWSnA=;
	b=A/Uw0yLTsO49joXgDsbNnS23YhFv8gyAWpUmfkNEGixnSFqzRZzzz3KpvnHsjA81PNFa
	 Pm3pG0c/fXh9kvr1QBP3ICzoP1YG8Gk5V7WWqCgCYd78zYfscyLk6jXX4dfpO+ycty+yl
	 vDj7n58oSuM0se4RTcnYiPBliqpfjiqOH69uuc1AgrLXZkqArWmpmdnj5cFyiNzptSOBZ
	 sT96eCcMXCp7K4HqUZrUsBI6hetRYMBhZotqeXFPKd0eb6KGcBIKE8jzY9IW+HRNajag0
	 02fE3+OFoaTpZM9I0cXP3apj0rsq4an829v+qVZ/q/VQHGIwQixJhQAfF6W1ReGtynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxKqYYc4;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4BF606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxKqYYc4
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso475019b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364043; x=1798968843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4JXOs/gFZzdCn2EjlCzN9OM3QZLIzgHrsylD7rWSnA=;
        b=bxKqYYc4+MjMu01UkHweXsRBwTFGqaAoMm2XQBBFr30EicZyEng6RoUfHryDSo632z
         k9GE6Sj2HJ9o0veY21Cog5gVmTRTc8eufQ6BS/ZhxW7Lz1NzLLwOJKWpu7a9I8tWdX/d
         XznU8MuASZWO9JfqS3HR1HieGBU6kS+7HPC63Fe+YhiewKhFXElA+nxl6N1KSFTk20OO
         SKdiAulid/WcOXsEH3d1ig/N5rv8CPJ6e4TyTVORNpDHz/UX9v93Jo7mv7Z+ukmYwevU
         +bk/oPyZxvtsF3OHN55zOQ+3OrINIwZMgawdQB3A1uG8LXJPtq7bHb03V5K21cbuhfpI
         85zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364043; x=1798968843;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C4JXOs/gFZzdCn2EjlCzN9OM3QZLIzgHrsylD7rWSnA=;
        b=WKSgLHgerfWGztVM+79IeT58HhBiOQfvNS5XVHl19rkFiEW4D/CMqm1sbe13wSbIIC
         jlSugi2JDQ0rywffiPD38RWTOL0bnIoV+fwGy/WZBXFnBvDXHEzuXtp0p3NMY45PAfpv
         5xcVOFRsRN1XUlMuyFDEcC8trX+kSf9RwP8Z0cqGrzmiagA1XJca5vwuD8gHVCiWqCGc
         VXffVqF4A7j7ZP1D0q54oERZ2WKq+1EYkXw2IBgCW+DSHM0FAA10gAAhCwMLThZRYcEz
         kXeV6v6deUxxuaQBmqT631W16EnR6GNJEvWzNsv7SZ9ODFJoXOfvVFq5d/fhYMvM64XQ
         mELg==
X-Forwarded-Encrypted: i=1; AL+hErHqEAmSO56BvczlI8Qz6U5ZD/bUfvEIZUUUmuqiTk9Rh6NvLzKQ6iOBsUL7DdB6IDoq6q3VIGIhnXaUtqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJI62FUR1XmWKQKx5ThrMrY46vVvEkJpu9udnTDDpKfIbQFmJm
	ZSaTrEcJsaF7TC7Y6V4J/Uxs4vzZqwusy8n0mdM8nwsz/ZcrnOzNshzC
X-Gm-Gg: AZFdTZdhmuIOUTjh1LSHeyDS5LWXjtcGYcNQY+2+o1Ki93aIw0PHnwJx0oY/DiSzSVU
	HpmGEDWlCZzf8o2IdkT84G9BHtzNv02N/RoeTL3xTxF1+yu/LuYfdQOUNLPeJ4aSg/FmqOMADlL
	SRDFMNtoruz+hOby8vk2L5VW3OzkxHufddlk6Tv1ZlbCZJ8gZQu07o6BLmuPgbpfNNcL/XV9A7c
	0Qd1ewFTBiq+Lwk3gti/E3TdQd+YgpxoXgSOofPp4/+YE7LUL6MYDLu7QnSGwAP9WVjVeQ38Ycs
	wgwZufzUH4ZqVgz2sTvuPEJWHsn1Huvbv4akktPYX21h8aR6QGkQ7SqKNN4YyryRx86q7ckQx3A
	azRdkB2zxjXbzN2tLIkl6RIe99B9VK93RiEEJtS7JoANWztkX3FZetmsWaERTefEqoUcB2jFU1w
	BFFAA49pg1UJjs6c3e140hLB2kUKuvkFKLY98eviXqIV/mSIxwRmIcF3sBxkL7xP45Lnm6gWiYu
	pmYiBmakcV2ytPGBz/m23utHfcky51N2+hhd9Ru0zQqIpFGBjvCaOzSEcWRwxvLOobw47bNwfHT
	zWdHVJpldr/jEiEI/4N6zUlEE5DJaExTMrtetnAsxey3Fk95BdyKvIAoNjo=
X-Received: by 2002:a05:6a20:3c8e:b0:3fb:2d3e:e61a with SMTP id adf61e73a8af0-430dd72940amr14342032637.30.1798364042631;
        Sun, 27 Dec 2026 01:34:02 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm18098107a12.21.2026.12.27.01.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:34:02 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Subject: [PATCH] USB: serial: kobil_sct: wait for write URB completion
Date: Sun, 27 Dec 2026 17:33:48 +0800
Message-ID: <179836402887.4604.10131501095307658037@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kobil_write() submits port->interrupt_out_urb in a loop separated only
by msleep(24) and returns immediately after submitting the final chunk,
while kobil_write_int_callback() is an empty stub. In addition,
priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
not serialized across concurrent writers.

If the previous interrupt OUT URB is still active (for example, on a
slow or NAKing device, when bInterval exceeds 24 ms, or across
consecutive writes), kobil_write() overwrites the active transfer buffer
and resubmits port->interrupt_out_urb, triggering the "URB submitted
while active" warning in usb_submit_urb().

Serialize kobil_write() with a per-port mutex and synchronize each write
URB with a completion signaled from kobil_write_int_callback(), bounded
by KOBIL_TIMEOUT. On timeout, cancel the URB synchronously with
usb_kill_urb() before returning. Propagate submission, timeout, and
completion errors after resetting the APDU buffer, and avoid restarting
port->interrupt_in_urb if the write was terminated due to close or
disconnect.

Note that kobil_write() already sleeps via usb_kill_urb() and
msleep(24); converting it to a fully asynchronous kfifo-backed write
path is left as a separate change.

Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org/T/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the active-URB warning in QEMU x86_64 with dummy_hcd and
raw_gadget using the syzbot C reproducer, writing the fix and
changelog, and verifying normal and stalled writes before and after
the change.

 drivers/usb/serial/kobil_sct.c | 49 ++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index 4a622cf8e..568039571 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -21,6 +21,8 @@
 
 #include <linux/kernel.h>
 #include <linux/errno.h>
+#include <linux/completion.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
@@ -101,6 +103,9 @@ static struct usb_serial_driver * const serial_drivers[] = {
 };
 
 struct kobil_private {
+	struct mutex write_lock; /* serializes buf and interrupt_out_urb */
+	struct completion write_done;
+	int write_status;
 	unsigned char buf[KOBIL_BUF_LENGTH]; /* buffer for the APDU to send */
 	int filled;  /* index of the last char in buf */
 	int cur_pos; /* index of the next char to send in buf */
@@ -132,6 +137,8 @@ static int kobil_port_probe(struct usb_serial_port *port)
 	if (!priv)
 		return -ENOMEM;
 
+	mutex_init(&priv->write_lock);
+	init_completion(&priv->write_done);
 	priv->filled = 0;
 	priv->cur_pos = 0;
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
@@ -161,6 +168,7 @@ static void kobil_port_remove(struct usb_serial_port *port)
 	struct kobil_private *priv;
 
 	priv = usb_get_serial_port_data(port);
+	mutex_destroy(&priv->write_lock);
 	kfree(priv);
 }
 
@@ -264,6 +272,11 @@ static void kobil_read_int_callback(struct urb *urb)
 
 static void kobil_write_int_callback(struct urb *urb)
 {
+	struct usb_serial_port *port = urb->context;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+
+	priv->write_status = urb->status;
+	complete(&priv->write_done);
 }
 
 
@@ -271,7 +284,7 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			const unsigned char *buf, int count)
 {
 	struct kobil_private *priv;
-	int length, todo, result;
+	int length, todo, result, err = 0;
 
 	if (count == 0) {
 		dev_dbg(&port->dev, "%s - write request of 0 bytes\n", __func__);
@@ -280,9 +293,12 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 
 	priv = usb_get_serial_port_data(port);
 
+	mutex_lock(&priv->write_lock);
+
 	if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
 		dev_dbg(&port->dev, "%s - Error: write request bigger than buffer size\n", __func__);
-		return -ENOMEM;
+		result = -ENOMEM;
+		goto out_unlock;
 	}
 
 	/* Copy data to buffer */
@@ -311,9 +327,27 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			port->interrupt_out_urb->transfer_buffer_length = length;
 
 			priv->cur_pos = priv->cur_pos + length;
+			reinit_completion(&priv->write_done);
 			result = usb_submit_urb(port->interrupt_out_urb,
 					GFP_ATOMIC);
 			dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, result);
+			if (result) {
+				err = result;
+				break;
+			}
+			if (!wait_for_completion_timeout(&priv->write_done,
+							 msecs_to_jiffies(KOBIL_TIMEOUT))) {
+				usb_kill_urb(port->interrupt_out_urb);
+				dev_dbg(&port->dev, "%s - Write URB timed out\n", __func__);
+				err = -ETIMEDOUT;
+				break;
+			}
+			if (priv->write_status) {
+				dev_dbg(&port->dev, "%s - Write URB status: %d\n",
+					__func__, priv->write_status);
+				err = priv->write_status;
+				break;
+			}
 			todo = priv->filled - priv->cur_pos;
 
 			if (todo > 0)
@@ -324,14 +358,19 @@ static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 		priv->cur_pos = 0;
 
 		/* start reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
+		if ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+		     priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) &&
+		    err != -ENOENT && err != -ECONNRESET && err != -ESHUTDOWN) {
 			result = usb_submit_urb(port->interrupt_in_urb,
 					GFP_ATOMIC);
 			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
 		}
 	}
-	return count;
+
+	result = err ? err : count;
+out_unlock:
+	mutex_unlock(&priv->write_lock);
+	return result;
 }
 
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

