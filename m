Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352731;
	b=hJbhQux/k0Lo0D2moXLhjP6KBaF6B0brFIyOmZvibrcr05lMOdXNZPkHGHjGFnai9fMb
	 2dwEgRyvvfDNwbCFyfSi/5N+r4pfj+8IQaH+DhjlM8/BYNPhEgZteV0QJMRfHfuUGUX4k
	 9gUU5yNTPteCHQ0kW7F0I7VL0LXbefgYIRCr8c7+rCuUHQF8B6/dhPWz0v4geijTEQ33d
	 3hsyqhjAMGRTt7ii7TelMXcSZNqdPhxt6zKpdeqMasC+Rp0fwLAYr28L9N+zd6gtPbpnS
	 gwHGXrxVBD29j7ZlZ+gQM9l7m58e0UVF32DsDpAu/INMUgt32Tco4O/NCktbnoPjXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eY9ZKH7raR5GHH+naJ3wlEqx0+2X4DC9njTkkj94drE=;
	b=FNP5czIqhZGb0kXNBcpjENua1P3qTAM1slJHQy/lgp5d5NQnVkRdROcQtFqe8ZQy5h3g
	 YS5FmyOGiLV2JhHUjIXJ1oJz5zVfrwG/us4JQonYpkg9SlOYgOk8S/wT3tXaZR6P0j/4S
	 qASt6fqWxxqaMoUvPOMaudAkxXC/Gb8ZYx3orv28Nv4hFMxm8V/YFaZhCQSUZpFfw/wT2
	 axbLSI5brwljPhquCp4oghTEP5MnCeVd8J1V9+D57dEdK/I3RhqPji2KUxTtl0a1Vxd7K
	 2IiUCI7vR/9bcsCmlkseXF5RwbGZQjYbMIbHqcmsr+nX1eGK7nE8gQHV+p/jpVpCYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0E1F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=eY9ZKH7raR
	5GHH+naJ3wlEqx0+2X4DC9njTkkj94drE=; b=MHz6YzCiTPEfFdmssM7a7/zl+O
	uobg6UwJGIE9jxpO1rbWfp6BfvDTQOjgq5Ia3tjX4/n0S9YDkxztWL0gXkI/u7b0
	pcgMDDUBVxD3rxHpOoyzbKH1a7VaTwrY4dJYPho39Fvr6rvrNXMSUWUQfYQZopCI
	xmw/VgVktzMLhuaFA=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2408:8670:ae1:0:7623:2b75:a9ee:53e8])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWmwDIKhJr7g6JAg--.53772S2;
	Fri, 04 Dec 2026 10:51:53 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: david@ixit.cz
Cc: oe-linux-nfc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] nfc: nfcmrvl: free skb when USB TX cannot be submitted
Date: Fri,  4 Dec 2026 10:51:47 +0800
Message-Id: <20261204025147.11753-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BLQMCkBWmwDIKhJr7g6JAg--.53772S2
X-Coremail-Antispam: 1UD129KBjvJXoW7urWfuFy8Xr4xGF1xJry8AFb_yoW8ZF1fpF
	Z8GFyYvFWDtrW0gF4Utr47ua15JanrCay8CFW29rn7ZFnxG3yxA3y8KF18Ga98urWqk3y2
	yFZ0qFZYgF1rJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8JV
	W8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK6IIF6r4UMxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	WUJVW8JbIYCTnIWIevJa73UjIFyTuYvjTRA0edDUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUOEWsNkVpSiQADsu

A bulk OUT endpoint with a zero maximum packet size makes
usb_submit_urb() return -EMSGSIZE. No completion callback runs, so the
skb handed to the USB transport is leaked. The in-flight count also
retains the increment taken before submission.

Free the skb on immediate send errors, including a missing endpoint or
failed URB allocation, and undo the count increment on submission failure.
Keep the existing return codes, successful submission, completion,
deferred queue, close and resume handling unchanged.

Base: 19cc08c1a6a650f8e54c0461ff198be6448f425d
Reported-by: syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6ff33f5523299c56d363
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -222,14 +222,19 @@
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
 	struct urb *urb;
 	unsigned int pipe;
-	int err;
-
-	if (!drv_data->bulk_tx_ep)
+	unsigned long flags;
+	int err;
+
+	if (!drv_data->bulk_tx_ep) {
+		kfree_skb(skb);
 		return -ENODEV;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
+	if (!urb) {
+		kfree_skb(skb);
 		return -ENOMEM;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -254,6 +259,10 @@
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
+		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
 	}

