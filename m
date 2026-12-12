Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797097553;
	b=JoBqBJuLvsJ742Syz1mlVROoiUwwBfAGiKwpMpAgwsR5/ULiek2+HYUreFmWTQStKilD
	 ncB644P47EG0jn66YBZFeBOgl9CM/6JLAjRzPT5dXiE9w85B6/3uXV27quOGRqNr8/mLY
	 pdurdKgHU/DRwra6XN62fFJUqcWNN/GNfAA0RGQHIbuy8nLKOxhWKgp7B+YHUZ1skKdr9
	 6j6aQ8x6vgI/IV5yNCWhMaUVPmAX6C2wY6dh1OFLxhv04Hy2rb+S5iCUBQJWNw8BQ1UaJ
	 V+XvhTnnE+6oRKJQb+w0R/xmkL7vBYSKarI0suQGE5JfYX4wYue4+Hqwxo5+P53TnWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
	b=z78VMUJTrXcDOdCEe+q4NdHhtChgq5ByfZXtljhuTS6/WjKrDHupdfNY8W+j+oE2ecMf
	 P1I4xsngD7EvOiatkZ61QUY9cy0r3rhXTlfnqx2JkOyugp7Kl58THjS13dkTsBZBdDAxU
	 ePHc0pRTFoN3p5lWmX7WYbi4KJPELlOrI3JBeP1+wVmWgf6YCZjPMMEeZcFvDNmHYHgmT
	 I5rt+X/ItmcdzmBtUUs5EXA6Ae+tbJsujRhSAWuaq4oPWRRqPQ5yCuvJZ6Ckf6x3eDgiv
	 hJeTUIPyP4EbX7ICo2i56CKdwbx80GpfUOBFwG5HhQZ1gbjoto3ZPTjrgXz64yPxAgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113FF606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554563b826so330031166b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797097551; cv=none;
        d=google.com; s=arc-20260327;
        b=cBaSecG+aR9o394Nvzr/xSl1CYnJSsO1sLgb1KKW7X2fFf9NaxVuAKUbh4z6O9Udf8
         9NV+Gjo3F+Wb2o8N9MNSFkK8Ggs0Mf2WJOZSC7D/LeEqPW82nP+I2qwHP8gbIFTOFgA6
         tmTteYjGerwZb+fTWZBYgsTHBDiE0u7RpB7wayksg6Q4HTJwSN6kfHmt6uRIXoCWz+Er
         kgTIfC3sqMenG+RozqwQYAwO1DBPkEPWQr96RC/a43qhpuiK3q3YGZetZ0xJpn0MmP83
         yDxUcO1cFBRWh5EGBkTMqLBbIp8I0+FFy3vfhqGHhpgmjbzqCXil6xbAioScq6YOsMiq
         IQAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        fh=adzczqxMaNL00xM01arIyT66POD00+jipNiqeO+XMZA=;
        b=etWRpd+CW92mRbgM3qX8Fcxa9/scxCdKVR4kClK8CS7KqJQ5EWOGZHqNu0Dm6GOGUx
         vNhTJNsHxTzpCsjvjvcdoXhq+Q++qYcdoQ0ncYSeOJqL5Mc0qmD/cBvRZ/UpsGbaDRK4
         Eg11/9F5Fhrgj1C7cB5YePXCS2TytWvbNm/qptiKok46xH+2CT0ZH4cU/zH+9rLV9iWd
         c1rucV06mQverLHLnD9IIhzrRCRzOFbeALXoxSshcZhe67d2vfBGZCjmDdn/vyfxYfOn
         7bNu/yJTN/nqjEn4rBh8h/UL1LjHyozdwouZH2vq/gYTbSNzZOc3fJGFdVBunOBiFRD1
         gFSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097551; x=1797702351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=gtlIpY+5KvhS0wZesGRlxE/Tdxx0+zScADpFXIKGljDXPW6TFP5W0JdN372vwzSVbr
         A4av9XcKu2RXALMXNpQD8SHJXF9nO/FiSKWQ4UuvzL/PXQD0KHro3v3rYEg8nroHKM+3
         YqSrb0HiH9kE6k9yRTOfiRJxTM0p0flNYjEr5ev60MDPdBiGSjG0opXWGaBwz0lX76W+
         TiWiQDACcABLOaaUpQ4dgKQn/TeLygbdcpqxOm4ZML56MP6sXL6dkKrglE3tniG8Xo5s
         +rx1h9xX1kOyRgVzFjsmpsmOX4884OIlKzF/a/owenZ4Hoy5V12wI+d+UlGfWDxhUsjK
         SOlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097551; x=1797702351;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=ZwUcDCUHBselItSy2cyM61Pi4SE5vypYBYZ0z+rWCp+YGYlni1DCw2UiPwvX9BbXlW
         C+Ii53P+VUNm2nbCsc3iZYd6nkeUX6G63fnu2bgLF06YZwchzsZEp+DyA83daGedd5OZ
         2a7NePu1caiYWbNN7gaXt5iyvBH7N97v95DvYwJoo4W2DQhvhGkMqeGFyIvAm3LB9OT0
         L9Um51WMdSFrkS8yCuIXgJuxAY5FfikgdXeex10Iw7Gm4FdtJ1gxTtKW5dikLLRPMRDw
         HVIwXrvW8XFYms5OcGHPGm0qyWkJNPqV8QJnRIz7lKiAvbGnPtYfuA0XcyXFsqvJ2Akl
         V6Wg==
X-Forwarded-Encrypted: i=1; AL+hErEbQ26EHsQE458gZso4704OoGsZ8sHzSRnUF3BkqGQXdhz79z3dFhLyUlIiHzBQmcp7W8KmmPE6m/ZvXj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UTO6Xf91Z8TUMcaGx/l+oWyDLjfgzq773X1KB2t7dEpBXPyEe
	IxCVSERWxAnz12a42xVijyE+nQkO0Cx+nXmwon5EvopFho8RRJoncRAQPoTXl/1nKrDii4tknuP
	4zc/juu2EbHEWqEt33k3eOCqxbsDQ+OI=
X-Gm-Gg: AZFdTZcmN65yW90xv3u8iKX4phutYZaJIAMeugTU5PHd0xDYBIn1Vpl0q6zqjxz3Xly
	yAX2vhXwfhtGG4P9qArGrABMHSjyZqUKJwE5uK9BDub7T8ebpGhk+t1yK0VXjk9wRkk1+DsQW1i
	+xnOBhu/Qu6COvGqpbazLSc2pfkamafbp8u3yA0Ye5+hpKvgtCh6NqZprRpqrjfoZwk4x2MWLyN
	pLoDMLtgF6Z6FT06zQjI7uCtZ1rAtXst5yw3NZ+euGFkTE0lUPwzx6xcHAKrP29RmRxGwWqSuzV
	a2iGZO2pPPP9azL4mvyWce44QABTn4PSYGaO2FTqPLQSyrLrVSUNge1Wqfknn+y/rlMxqB34IMI
	ubgVukLJyAe1RVa36LzNWWF7YrYkjXV+E14vhhePkI8IUYBP5DvgOeVgZtA==
X-Received: by 2002:a17:907:b40c:b0:c52:5185:e6eb with SMTP id
 a640c23a62f3a-c55e936c1b4mr195585466b.4.1797097550999; Sat, 12 Dec 2026
 09:45:50 -0800 (PST)
Received: from 539206464776 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 12:45:50 -0500
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 11:39:51 -0600
From: Joshua Warren <joshua.s.warren@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:45:50 -0500
X-Gm-Features: Aa3M54ogxSLi4RLr7Rkr1YnsnAerh-OU6QbfoU5u9qmLprKSjydkfJMskoAJcqY
Message-ID: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
Subject: [PATCH net] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev).

If system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
and pci_save_state() has never populated pdev->saved_config_space. Because
pci_restore_state() does not check dev->state_saved, atl_resume_common()
overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index c15506667b54..9b6c7bf04215 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -400,17 +400,11 @@ static int aq_suspend_common(struct device *dev)
 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;

-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();

-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)
