Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554277;
	b=BKVxxIvVrW6Y5hXPXI6EX/IicDWgxxwcs+sUtZFsA59HDFfnAjOddk7KIZGDZF+R9odk
	 9Hbp97UyFyapK+j+1aFrhMeo+xyFPsc0rd/6rzzf6eHI5GkAaWP8zHbGaKfhHiFv4UhQw
	 S9m1GKcjmmlFo/eokF7mIQJiRqNnYPDLi7GgFwIidq7Lj3v/tFoWFRVDFSFKQBzdsOwiG
	 A72alxcn0YTFc4kt7bvBUCIxYPgWgwbqRwSC+xWXeHqhwZIn7IGefqC7jgEJboGwNEISA
	 4hIKVcBuuVNtLBYMj2oHLyHz8mkNWNpE0eA+K1CweDckBW3zEhVvyT3RD2T43XxoYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
	b=z9IVEXsbtYS/WMfsnbyxkS16LgBUip3CPIfOXI1pa/r8jgiKTTL+MGbDIMepQD82CThk
	 gbOuKYmYb0h49WXI6iLWLr6kNX3+oVivim7xV07V4nv4F7qFwoPcEf8CDl/7S0OT55vsY
	 4JMcAiBgqAumfzfFQx7FRR5l3+sXqJOfM7muft0adAhT+WmiXfmMwtmA9Z62Pkm5uKXVR
	 5AiojA6ZXKFgfpealUFOjmlfuQ4SD1Mvu35MeUpCYuZq2pn3yI2w/fkW9JvmbSzunVPnd
	 4vr5CQWLhC4q2PmIZOurB6q1fOQXwJYkpkv2JIuhq2bEb8J7JXwHhTqJh4rKqwixZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="DS6ug/x+";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BD8606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BD8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DS6ug/x+
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so7233095c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798554275; x=1799159075; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=DS6ug/x+xQakaBCSvrD3HQ/9XPNwQf8gBAS5dCjV9F4aYSVjj+riz2pyz4+rCmzePl
         ZjRFdVGMaEcmyH8aceTjEkLtBYWeC5IQLCsLTH4x+NRHOOCYTctPpEJPDBYYbbQZPm/9
         Q8qhW3wAGG4/L4ydrPR2XU0cH8WLtv40Gx43k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554275; x=1799159075;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=ZJns8l+5frgE1nlypKCIlqmnswuXjniRbVkVgwTvuaj2QUhhzi4UIlu0hBRZ26Bdwr
         06h5nhCjRhU0oeizVxjh9si8l5kaa1Tmr4+SNk6jyvyOWaA7fC08zs1gM/0XqjbyEnOp
         xmlDGE9nwVMDZ7m96ybpy5/aGQDtQ5N9yf5SuSiRU2G4g8U2OcXj2h6da34+yGbQYUU0
         p9EPo1Z02JVxqvCoPks3mmIQ0yvi3X+hi0Z+w15iSb1EoHvRUHYXmOugDsZAlKsbIBLc
         mb9HSbfLpcjdgGqkk/xQyt4Q15RFRbFF91ydh9UuQIUSs2NPfrZMYv7tGwtl4m/mLqrn
         H+IQ==
X-Forwarded-Encrypted: i=1; AL+hErFdR+S3wL7qg2m73N+ht+PCEBzklOLjXHegbSB16yIJ0ARsyYaPcC7nLT+32EtUS2gKOPpFgObPE5WHKXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiz+ehLIHZDw3sDQzWJtVhT+VncaEkiTTMhXDamIyJHUyNFbSt
	Hz1dkfbitWA6sBTJNHVx4gChrn4JydFvuhw02BtrFXutTiTGadqFWhiO8f06TUBE7Q==
X-Gm-Gg: AZFdTZfaeoNMjinMfWlfqb0hLlIIFQXfk/2LMU0/vxjPI9WBYchAAC3U1uhGz9IgnJE
	F1X52BOnly52Cv+cJTZVv29mFUZG2MosnPIBM6MWWj8Mq6xmXNuMEb9cM3Hcjxqx1aNRjlYqJ6K
	xltMJdqGxHBp18mLNT8xxtSJ/HgZK0Z6MXP+0eYnI+jUoDsJLRIR8J3xE3to3kBdBGfjiVwUXIp
	HvXwHDmUHEPTBndHEWq0Ka+9fkv3a3bv1kcT8op8O2T2Ew2lTSyRuuni+/rAacj7l5IyKCAO1X9
	wk4jxmcZrG8lbuCu7OEVecKdKh3HsOq4kuHc5DykdqHGOrYqY6G8hkRiW6+TLsJ+I5nfmAIRfOT
	lOdAfas+bD4Id/hBfYVyeGBkmvo+cYS4FbTf3hiie+AwvYdqCgUFZIV5mIblCrmdTIr/mK/WcHV
	BoeMxFaOCn3dDr+Wd1tkj7ifd8HUCvn/9yxiLU6ccQi2RcUfPkhbutOw6bgJ2MzA2LtCiizuVEE
	IxbzUfNSP5VK/8ZH+jL8R7hsLwZk1FHbHhgj4qlkmG5AhFQMTmKiZESE3XsD1U7ZuYUOKDrLKwI
	2DOog0P8X9l2nuD8pXzzqPm0vxMt6xwV3JsG+0lA3Z48D4Kum/yr7HSROHjaWktUb3Hr2gJYwjk
	odKAUL6ruafiwIkILllB3eBjoj46aUvX4vm5Frg4w
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr19987769c88.1.1798554275323;
        Tue, 29 Dec 2026 06:24:35 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm80935728c88.2.2026.12.29.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:24:34 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 29 Dec 2026 22:24:10 +0800
Subject: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
X-B4-Tracking: v=1; b=H4sIAInCM2sC/yXNQQ6CMBCF4auQWTuJTImNXsW4aMsgI0jJtCgJ4
 e5W3bzk2/xvg8QqnOBSbaD8kiRxKqgPFYTeTXdGaYuBjnSqiQh9g2sfBJ95QI3j6F0YcI6ay7x
 ZsTG2tfZsvHEdlMqs3Mn6e7je/k6Lf3DI3yzs+wcRvMupgwAAAA==
X-Change-ID: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

If xhci_mtk_host_disable() fails, it returns an error without unwinding
the host controller and port power-down. Because xhci_mtk_suspend()
aborts on that error, the PM core skips xhci_mtk_resume() and leaves
them powered down, causing subsequent xHCI commands to time out and
attached USB devices to be lost.

Explicitly call xhci_mtk_host_enable() in the suspend error path to
restore the host state before restarting root-hub polling, and skip
restarting polling if re-enabling fails.

Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/usb/host/xhci-mtk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 45ec1e98c287..37a19c4a4a8f 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -763,13 +763,15 @@ static int __maybe_unused xhci_mtk_suspend(struct device *dev)
 
 	ret = xhci_mtk_host_disable(mtk);
 	if (ret)
-		goto restart_poll_rh;
+		goto enable_host;
 
 	clk_bulk_disable_unprepare(BULK_CLKS_NUM, mtk->clks);
 	usb_wakeup_set(mtk, true);
 	return 0;
 
-restart_poll_rh:
+enable_host:
+	if (xhci_mtk_host_enable(mtk))
+		return ret;
 	xhci_dbg(xhci, "%s: restart port polling\n", __func__);
 	if (shared_hcd) {
 		set_bit(HCD_FLAG_POLL_RH, &shared_hcd->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af

