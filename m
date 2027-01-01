Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762618;
	b=r32qaNNvqo0w3fCromJqpavksTcVIgj9RcEuqNswT5BDGqkoN8lMxfGWqdvih9moVTXA
	 /2cqO+hpHRaAAM8DZLOtkFDBRfA7W9YinxQyqajtEUq8JtoRngec+ynnwH5SoVQuukIVU
	 OGIga4r+oCmWj1T3u1w3fjIYVmKkwcKuYfsMa1CfEumW2y3dNmo3vwzW7x7cUdEvTITsA
	 azA/DHTPJNRoATn/qr6XbDXmdEzUJuh7L6f1IHBTIgzD9S+34ttuwKkZKfWn2BB0JboxV
	 WJsNiqazIFU8LSaKPpaVCFM1bpRtrcvQ3QbTvjzUV7LIoYkWfYVlyce4Yl8tJjT35tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
	b=keAtIixRz843H+B2Fnwp1mITJFeXr4fza7dWftVCaB+ahj7Q12eEyYOYB8adREDOoZxx
	 lddTx6HF/vIJBqxXovwKZo7RsgbOALVB01IE1DXJv++VZfp50DUHxn7XH7rrKt6IFY6pX
	 fua9E2x8fRghRUJ2mFxznh5+9+wL+YiTgQT0BkUT6rcJMYu/zAHrucSrp0INB6mRPz06o
	 pPJmdXp402nUxKC4QIXonPGT2kFxpfHASkmnU6Wwy+53iWvFdG8g7ptnOnmHTmqn4Hmis
	 UFZgdEX3WeKoUwXXsxjtxx8xOC30kSAZjWLyBwg2l4/ww9UXxc9VgaOoNukAhwXKpPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F279606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F279606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso5785905e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762617; x=1799367417; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=zBOTerq5jhFxHFjFc7KUsCbenvjiaA/P9V0Pr3MjWrXAiNPCqp/7QUEY4L80CE1cam
         vgNWU6LEyMD4F+wIJjWdAOP977cdJ30GnBeEru0Dupq6dsY/lfowYuPJt9J04k2YAju1
         vG/EdGcL1Tff8HnasX109V9UuPrteac73HXwNUzPuilnuot6cRf146sDwGQPpdzGNtBW
         NUHLJnnz9EIvXCE4dz/6+QmC74scpd0V767VmBVSRZWfhaB3DlKiQNi85/q92j9fOghN
         Q/Gf3ZOQWopSp9LOIH9x5dXKGogOTP7yvDmR1iajajExh3mKFe/BoaHZhGAHhlEjQEM9
         2A7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762617; x=1799367417;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=TWimBUAlj3pKce7wS/lDKQPRq0RnQI0RLrGh2nubWjC17Zk7Pq/0clZNClx1dqvr/Y
         pddK1d3T7PpaqNqas1F9qLrAwhn7xUEN9E7BsXp8oZqRaINWOM405JKXsotei4fvHIAN
         5QotMRUGoXa42QzmVvjJALoPQXgWbjUfAA/MxE+8e7KfyzDKLjUeCSydneo2u+WSsz3z
         JR/DkojhdA6oMEF00cLmMGDJ7XXcxBWOlwLxnkmo8pHF/9UTEompA/4tqa0gvweT2coT
         tvyBgKn1KY+MKrX+kFuaeYh/B0XCPDtIayCgf8KIroaqgAVTsDSI3Qcxj76unBaDBw/F
         XJAg==
X-Forwarded-Encrypted: i=1; AL+hErFIYkaKswYC4rtciyCPmpwjhV49RL+2V4MmZcV++0V80f9YOVR6//pLmvutBKuoL2fdtrc32PdXdfWxPyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOO2gFtFXaMZXqF9HB3wX3yk+ftdHRa4WS5fVNw1Jw/w/oUe8O
	JLNR5tLB1i9C0UK8m4SXPRrfnpS2PPCWTmgCnkYIM2p0S3XxvWKIJmYq
X-Gm-Gg: AZFdTZc14YfNw5gfMrLEGSoiCQIXQTc/L7mEzAW82YayfjgNFVZCk6iAyR2eIvuBTbb
	Vd1Wf9fdG7BxRwQC6eDRNmH0gCWVyLQXVhxm+KgAqRVml2iHsHB097CZCipyAxinbXd8s7ZlT01
	CZCVNczz+nnSHDDbAwE8Ocw3o+lgNkEPMaQfmzZSpJYtwjtmkK3eAODCz6q5YFeog4q2eFvMaai
	praD9V0ziJu0nYn+hliGAx+kevYqrg+X4LI2HOmKnCjE/wHdm1BMdl1yOTp1XXr5P9cH0f+64DY
	1G7QbpWsfIistnV2tJ6ADRW6EAMc863cqZobmbUl4A55YBx1aYWXxVF9aHW5FKi09ePAI0R4JUP
	IrK1nrHJ2Mj+h2nl/RFXFgs4W0dS0aABj6d7k9Tj3uCPyxM3RlSgMcbwb6yY7/8B4VNORSSYyzv
	7+owKZ95qnsTrQf4gA4R7S14bHoVqBSgKuJEaR3+NbatVHOqqXT/f5pohMKrhDhwAAMEOmRm4Po
	kLH817M1SHvCgUqrZrH+f9sEmHd8MNZWrJCc79K3iqGATIl+NTCGc+9ZyIhxqD7X2JQKcXv133f
	Ir1xkMDYH5dT5A8aV0JWYowiYW39aapDdkF6tl4q8Eixn/MSG+rzp1ioxg==
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr431042875e9.21.1798762616549;
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm503210175e9.4.2026.12.31.16.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:50 +0300
Subject: [PATCH] usb: renesas_usbhs: check the endpoint number from wIndex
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
Message-Id: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEghQQV6kYEmOKGVIUlxYJ5
 e4EOr7h/wOUk7BCXx2Q+Csq71hgHhXQ7OOLUcZisLV1xjY1bhpmxcQkK/4kjrzj1LW+CUTkjIc
 Srokn2e/pc/hbt7Awfa4T5HwCHWwMd3YAAAA=
X-Change-ID: 20261230-usbhs-recip-windex-f87a3bccc61a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-usb@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762615; l=1865;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=IPkckfIT8q2QpP+Mlt448BJIEuI5dM/9gctTOAZp1NQ=;
 b=axnwbOgMPqaSPgMc+tzJR4x/XQ7g2tZRcENpTBJX60IKP1V2m4TWC3W8r34o+iAHXJmCzeHzW
 vLp4MYQ5zvYBj4H7gNQc5jc248PxCjjDuDcKKd0nUvSUMhH5iLHGy0U
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbhsg_recip_run_handle() takes the endpoint number of a standard
GET_STATUS, SET_FEATURE or CLEAR_FEATURE request from wIndex, which can
be 0 to 15, and uses it to index gpriv->uep[]. That array has one entry
per pipe, and the default pipe configuration used by RZ/G2L and older
SH-Mobile parts has only 10 pipes. A USB host can therefore make the
gadget read past the array and use the pipe pointer it finds there.

Reject endpoint numbers beyond uep_size, as is already done for
requests without a pipe.

Fixes: 2f98382dcdfe ("usb: renesas_usbhs: Add Renesas USBHS Gadget")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Only configurations with
fewer than 16 pipes are affected (the default pipe table, used by
RZ/G2L). Based on current mainline (f69035c81d). No reproducer was run
and I have no such hardware. Build-tested with LLVM=1 W=1 and
USB_RENESAS_USBHS_UDC=m (COMPILE_TEST).
---
 drivers/usb/renesas_usbhs/mod_gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/renesas_usbhs/mod_gadget.c b/drivers/usb/renesas_usbhs/mod_gadget.c
index 92f4f35f8b..efea0d1389 100644
--- a/drivers/usb/renesas_usbhs/mod_gadget.c
+++ b/drivers/usb/renesas_usbhs/mod_gadget.c
@@ -413,6 +413,11 @@ static int usbhsg_recip_run_handle(struct usbhs_priv *priv,
 		    struct usb_ctrlrequest *ctrl);
 	char *msg;
 
+	if (nth >= gpriv->uep_size) {
+		dev_err(dev, "wrong recip request\n");
+		return -EINVAL;
+	}
+
 	uep = usbhsg_gpriv_to_nth_uep(gpriv, nth);
 	pipe = usbhsg_uep_to_pipe(uep);
 	if (!pipe) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-usbhs-recip-windex-f87a3bccc61a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

