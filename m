Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862413;
	b=yjfGsnYXk2t9RHfE2Tzs1iANGCm7+k9/l+t5ZYfz+eWN/dTDtQwYMCWff+C2+U+2LajV
	 Qk13EspPhkKrnxXg3S9suWh8YFsH+eTuHZFOlU2VjSygPo2vqTJL49+ULZtMiWW4cDtbA
	 H6OHwfPLGkGRx4OAhJrpymAgtXxQyRXSHNtXwO7h/BF1qi8ycZw0DEOHUFRk6+pbep4rD
	 Q8tcpTnh4/kjyhSkBiyKQ4D6UKBt4LX5p7gfNvNwHEbDIznwfwO995AWS5MrUQRgxdnRx
	 C1I9fmQu3YNcEUYEzRF/wZ0++yPog5NKf/6bHBMgossgmzte21KyT7OYhJyhUrV7ycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
	b=yBty+YIOnmR3qYOeR+Ebg3Ivx19QfHah9CF7QI/N4P/3S5GHGax6/EWJv4MWQRPyF31j
	 9YILNtfJVDuN8N/xoBWKzI2mh1ykDorC7ctNz4io8yokgymOKaw4ln+eWJm/tOsY/GXVZ
	 3s3YubRQXCrjPN5Xe9mhxDUQpTTKLzqGxLhW1LxWb46I4XXvuLOXWmx+CaUR3qMeY8fQf
	 rHWt2COoKmhaY2lwuDTTT5nCyW2Ac6GpZ1lKPp70cSAXbHhmvTkx4rVwgls9pIyCgzVHn
	 wI1+6hf8z36Uq0i770eiIi6XJsX048hLdHlPLVBqt19Mrr5Vy9bO2mN9n0wyErUqU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8Q7ohmF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5448B606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5448B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8Q7ohmF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24530935e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862412; x=1798467212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
        b=A8Q7ohmFgd2QbhnQFdh3x3jknl30B7z/IOS7nH5ERtvu7sAKYSNndlGDAjYo506PYP
         tMT2BPfo3r795W7YFv5rtKYtzX5ED47ynIbaKhjPJwT0AZsUi/v6HEBUG0S4HkVnBd4i
         ZnlkSf8puSRvGDeR/EZiaaok0H3HAVe22I0cTChPSRDb/V7vjHh4ZKYi273TNh/ddth4
         FocQOanjJh5GTJXt279MKrZUfPObht4RAh1O4LebeMoqKFxFDzimT2b4DC+20fJvMyGF
         F7FF+l1hB1lRTVckIP+2fS9JoE5glNyg4MqVgpREDFMmI1g+Izl0RUjyh878CjjtETcb
         8woQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862412; x=1798467212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
        b=xY25haCtknn1211Ik5hR2hS84vpalRZWUgzK6E9JN3RBR70GGsn8EfSDBEwpMqYsDA
         ch1YncWIP2VNBlHWQY0+nVG9W82ewLFk4QsORjukfBUaaSVUuTyebpkrPZRxGtoV+joO
         8vAC8Ow5r0+Wr4qWWgXFtCd/3xphSiP8nWsAONLG9HEKYz3jinrCR2CfWp5vniW034/w
         qf3S2a6uERa69zjcfwfJmcG4+oHFG+F+jK4GJwWdAU9PrAJOfMO6F2re3lqbob76BZEA
         PJmxVIgGtYAj1Fk0dBZXO5hBfwwJTNi4uPssazO9pgaiuheLpGTnZNGZxiipzqyHc37U
         OZpw==
X-Forwarded-Encrypted: i=1; AL+hErG/ZnbYMYUoJvW0CvcNmIiM9Va70GdjbYUsGkyZVSbDGRl9OJ+zlbriZhOKCmQ9+kFg4SuqrmaKHJotB8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD7V6zxtqouD2KrRyIu+2O4STzhsqmwtroy7+PFiXwBFXDFDGe
	gAAMeslC1LLZO/OpjuqobQ6PVSy7ghsraLAOWLtq1r3RUIZPiwCpYY5F
X-Gm-Gg: AZFdTZegTFNep5Rjwr1au8uNTUNU5lrxHc6msoZcUBz3rVOHyGh91sW+uFa42bhPFAx
	+Gvl7Kg88/eDVwncyhGZ1qWmc12PUMcnXEMA2MCy2/NinKUeoVxvUSUJ1puTfLb57KmI8HYDqCp
	X+b7fHq8oH0qtKHxkuaKKupV+xdZwPqiHdT8nF24ZlG0bYURMHC7rtCc/N4ijpBKLFULmmKi3rK
	JGdwrW6pZt9Lfo415EjZSdWJieeA871SlJTneYbnPmsEqBAWDLfEmmN/tcxYY4d5OzIl943Pywc
	1FNayTLrcTq4oUEq266uEEeipy+/42WQP3KKBfIqDK5+LgVI4i25ua+3ZTm1DaKSWlTJCeXgoUB
	A6W0c7lTJ+jdEmZ9cydbz/C4mM+KmrqSnJHGf2DToHg+uXAfVixeaOak2+jnMWMn7uANxdTvj9h
	OrTQAAcCZf14xKAHi3HglOJ5HsbK0jyrNlsoVg7VEygyvKLrWdu3IIXOtp/6lnx1j9KUFaxbSCW
	jPNjRX94WS1L5g7lk9w2GiCVPug1emNICHxyMCNf+HVQiWldjPIAyw5EwJGq3NCeJm7+amZetOb
	9RmUzVyS3w1Qub/Ks+I0jvSSNms/WTp7lCZAcNgbt8FnuyHDVbXULYm9/76okVAEdFggjMRM/kf
	uwDlqSb4+tzWCjE8LM28zBsrE4SPkRiB4UfX46ATkLgYZY6GqDivfgHkqVSn679j5eO0eSAzyoq
	1cakUwNg==
X-Received: by 2002:a05:600c:83c8:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bdb2734044mr129956965e9.2.1797862411414;
        Mon, 21 Dec 2026 06:13:31 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f29b01865ced5aaf3d55b65.dip0.t-ipconnect.de. [2003:e3:7f29:b018:65ce:d5aa:f3d5:5b65])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm17444984f8f.4.2026.12.21.06.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:13:31 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org,
	jacek.lawrynowicz@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Javid Rzayev <javid.rzyv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] accel/ivpu: Add PCI shutdown callback
Date: Mon, 21 Dec 2026 15:13:25 +0100
Message-ID: <20261221141326.47255-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Use the already existing ivpu_remove() as PCI shutdown callback, like
habanalabs does. It is safer and already tested path.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Sorry for the noise with v1 and v2.

Changes in v3:
- Now I use already existing ivpu_remove() as shutdown callback,
  same like habanalabs does, also in my previous tests modprobe -r
  before poweroff always kept host alive
- In v2 reset_lock stayed held after shutdown and it can make
  deadlock in device_shutdown(), Sashiko AI review found it
- v2: https://lore.kernel.org/all/20261220162644.6857-1-javid.rzyv@gmail.com/

Changes in v2:
- I made own shutdown function in ivpu_pm.c after Sashiko AI review
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

I tested on my Arrow Lake NPU 8086:ad1d, NPU passed to KVM guest.
With the same guest kernel without this patch (base bc1673beace7)
host hangs. With v3 host is alive 4 out of 4: on host 7.4-rc7 one
poweroff and one virsh shutdown right after host boot, and on host
6.12.122 also one poweroff and one virsh shutdown.

How to reproduce: in the guest run npuload (a small program which
opens /dev/accel/accel0 and creates buffers in a loop) and right
after it poweroff.

 drivers/accel/ivpu/ivpu_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..e52617ab3f62 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_remove,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

