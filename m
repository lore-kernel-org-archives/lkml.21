Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762710;
	b=WthhE+N8/HAIcFLYC/9YOciVXtrUOWWUau8f6Oku/vGpGdF/6J0oH2oTG471vpe8S86c
	 8aghSNit0Y/j6KtRq/ax61HcLkKZ1cPyEPE79O4zyrx6Vi3pI4iYAwxB+K7VWSiGc4rH2
	 iZ/us41KzWO+qOYaYQwk5Cge/Y+pZVOi+QGvrqHE/QVMhx3qAGxQpbsmRJkCSES5R4JKs
	 7JEIs7/6K4hz4gj8UfpNOyfnHTKYAEXXsr0MSDR7GjOIX44zCVd/tMSdo2Cj8sJDxQFvB
	 Rf1qgzQ2aBKEGXv/qIkwHR346WnP2g0uKR9xBqn/bbKOvz8E7z8EY3KuYtrhup74KZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
	b=XhCMqG/PieFSHVDJOYt+X4VnN3QgAqiLMz0mIT7wCaVvOUo+Pxoh+VPhffc7znyEKpfM
	 tESkZSM7nv5sPS8+HLHvTJjTTZ9K5uE+QhrailhvafCoMizMc30uULpKhWQB7+zJ4YGiW
	 7pJiN3InYLLvSVRNFD0JE8c+5sGrE3yCpfjgFMJqlHxmhWv8F+uQkmqN//TBFDl32fCSL
	 onJZeScpkObWlh5XSJr17fHCBb79CIVURhIwQmprCdIAmUbJgGSzYn0PDdeJo+wq6zzqw
	 c0QsDLSEbIV4UZ0ZYdAQf1zOYMfpOfMZoFJVEIElVzt6cE66W1VhWgzR+NxrQek9IJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3568D606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3568D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0Tnjsq
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso54939505e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762708; x=1799367508; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=ju0TnjsqfdJ2GjyQbnIWM4GyDxSjlj0XMo/b1xUvR1wdmwoBHAAmdDwk7sN06d3foB
         /o5uoMTQ0UoyFFjDomFtZ7nMsvIm3nkLI8DtSaGkoupDkwUOiiy+mY7O/jnWQWLE6C8j
         8HknJPiSQjW0u4RttjTNtciZqaSU2qkN0bFK1y7PMMPLRDywE5YaegqnOqmIJI2P7CmS
         A+9o/+10tJFatQ/AXzilgBn5HJRzs117Bt+S/HWvVx6PQs11ZASfh4jqK5kS8cohLYo6
         X4HyfweU2nMsTsbYcLa2pplUi6ETEJ67NTRweokOgSL8gETPGtsdDeH402/hHyuiIb+G
         NwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762708; x=1799367508;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mzyTGdpjadqA+tD0bsVYlNRPsho4t01HTP4Wmiybkx0=;
        b=OW9w7pEfDsQOFf+ykw6f/RlWW9Vltb8sf5p+SVB5fKFvtNqsJOyZBDCxrQLQdLFVwP
         E+lNaF4rFSYkDSiQNDVapwmYq5oFzexKI0WnTWc/7hJxiDmlrD3r/MwdIO/sqHRl/tOT
         WBhqeLwnfFtw6Imfbw8ER30wZNCa7ZnUmXQHO8GtDymZCf2Kze18WaPUc6ec2CTIEqgR
         Dku7t64EuZiOG+OVShNUlishiHE23M4QTIgqrv9edSCzFTclE9p36LYbXhudz53yIDWT
         Rmd7U6PdBmhB8ZWvZfRtVcqPnvV2qhG7Imrag12iRn/F6bP15wAhZIEOFXWnbNu4pCbX
         K6Ig==
X-Forwarded-Encrypted: i=1; AL+hErFOj7IUOg/nmt67g/8HFajLnG5gTHAsIcdUtPbp/g3BLFRRehvsH1+v4EmfZgPWPVFgSqedVZhhr8fY5qQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtQFW+fxonfV+JfAn/h5+26lSdf/Y5wrvvBlSKjgKaEC+KlbEn
	RBqYNhu5WaMMrbLms5hCLqh63byClSKeZsbkZqOUBO+HIh9/BKe2IFNb
X-Gm-Gg: AZFdTZd/i8yt0/6wEfD2KpPyDIje9yx42gOfgllrSigjfSv6y+796j7WZ7WO205xHEO
	GKUzlhKKST+OUwgl40Dh0yL+JkTnsSUHp4E2IqoOl9mw0gHRYAwUzPjdahSBjBpda1DsN534ZKD
	xrT+nbT/vCFiSAEW4oiE8cqv/lA7jtGSGnrp8UUiqBri7gnpSUb6jZSiVNNzh04tvR0iidQO4KA
	sJiTME8Ly8XDJ5rh88GfF1tXrv3kfTC811fHQhGmpA8wiFLP50K8KLRQPFZC5ir3bg78YWkKDvr
	QXP5pmZiFslZNEdzNjcK/yCS+PpWxePr2dpHhqKF4ecFvLBG1aFctP5Cw5lyLEh8I8veqtx1ME2
	gGK7OKoS3VG7iPmk2Ntr5Q3AHKoS7k9yOyboWpP3/BP18e/nQ85grk1D5/laFiW37j6JXgfq3nl
	UJ45/LtRGMpoEWDooLnGbcl4gSOSMtLaKguGsIpg+sO6B/M8GbfbYkZEgXm/xZIA81/Gv/8x2Wa
	0FS93QunJSxAOiq2/CkIhwC0ETGiSu9GiwuVrXeSwW1SaYNpwzo8BlZ6SCZnknWsChiI9iWkpj9
	MXYwgc7aAlj41r+nduokEj2LBM6FZBsbayqsxb8k70Du1s9YObnuCeaYuQ==
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id 5b1f17b1804b1-4bdcf8df3e5mr504099225e9.30.1798762708554;
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm314402025e9.14.2026.12.31.16.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:28 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:22 +0300
Subject: [PATCH] usb: gadget: f_tcm: check the command IU length against
 the transfer
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-f-tcm-cmd-iu-len-v1-1-ae0d004af197@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SlRCuIhbVThmhpEUk4u6K5
 Vv8f0EgzxSgTi7wdHDgxUVkaQJ6UK4nZBMNUsgik7lAi5ueUc8GeceJHKpSWZVTJUxRQsxWT5b
 Pb9m0v8PejaS39wP3/QA45GEtdAAAAA==
X-Change-ID: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, Hui Peng <benquike@gmail.com>, 
 linux-usb@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762707; l=2275;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=WLzftsl1zXSM7eFoKBo90nJolmZ6zuFYAiKyQcMIMgQ=;
 b=H78Z/P1kWv/SMt8VdKV+1i7gH/qI3H6QRBQsRY1cFtXvv9IQuK12FiRw6Gc+2VfFByNfxx2Q4
 cRlbz5q/9v9C/3Z+UK6yBQXj+9laaL9286XZzRvEl3eYnMUIm855kc/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbg_submit_command() copies cmd_len bytes of CDB from a UAS command IU,
where cmd_len comes from the IU's length field and is only limited to
USBG_MAX_CMD (64). The IU sits in a buffer of ep_cmd->maxpacket bytes
and req->actual is never looked at. At full speed the command endpoint
has a maxpacket of 64, so a host can make the copy read up to 16 bytes
past the buffer, and at any speed a short IU makes it use stale data
from an earlier command.

Answer a command IU that is shorter than the CDB it claims to carry
with an INVALID INFORMATION UNIT response, as is done for an unknown IU
type. That path sends the response and then queues the request on
ep_cmd again.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
A short IU now gets the same response as an unknown IU type; the existing
oversized-length path, which returns without queuing the request again,
is left as it is.

The same length check was part of Hui Peng's combined patch "usb: gadget:
fix f_printer ep0 overflow/list race and f_hid/f_tcm/f_eem bounds"
(19 Sep 2026), which review asked to split per driver; I could not find a
split f_tcm version on the list.
Based on current mainline (f69035c81d). No reproducer was run.
Build-tested with LLVM=1 W=1 and USB_F_TCM=m.
---
 drivers/usb/gadget/function/f_tcm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 5b358acb4a..947edaca06 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1458,6 +1458,10 @@ static int usbg_submit_command(struct f_uas *fu, struct usb_request *req)
 		hash_del(&stream->node);
 		return -EINVAL;
 	}
+	if (req->actual < offsetof(struct command_iu, cdb) + cmd_len) {
+		cmd->tmr_rsp = RC_INVALID_INFO_UNIT;
+		goto skip;
+	}
 	memcpy(cmd->cmd_buf, cmd_iu->cdb, cmd_len);
 
 	switch (cmd_iu->prio_attr & 0x7) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-f-tcm-cmd-iu-len-a7afa3e90d67

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

