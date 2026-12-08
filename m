Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712280;
	b=KGpbwKkfUgazQyyapqma9KpckSZgz62Wt1TDX7v0WXjRz6ztMaPtvmqXIkvUAEFMNPnJ
	 OtpzEFe6K/a7n5Sx02s8ECYB4SlvO2QoQ4gYN4Y7LZxQidaaKFa3KioOdGwi4jI+c60Bm
	 vUWRPNTiI3YMaKz2UwahiRgnWtktF6xaCEvLb4Om8wlMprvB0u51K/+2H31h8h48VQqTp
	 qQNWlG7DvmB5ZWBXUR1YPo5XK8UkExS+CgFY4Q5w7WG7AVxscMeJDEwPReyewXFg4hrjf
	 /gpr0uAN9icY6v5nFdAYa19eSNy6feaeS7H+i5n0upsGLBhAxHjEw2yAdAhBQVpk0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712280;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4ZZCX8FPBY2+UFKKNVQq/Y9EW3eUPAuG6uEt0KkgdnM=;
	b=u5d17p114cknfkzkq3jt+7zhjAtWwKjuEZYWIdoPNcZX9mB2f12Fc228d2NDINwXfpGs
	 +8YG0EQgJ1Av6EWwxFgz1biaEIDUqUpyhOKkrlRUkmZkSWtHHCI42hUpgVj7JiLf80SIH
	 32ORrdQxahnW+WzILmMlAHANY6hPY5xiGZTI9b12nnN85oX31BwHfWW+5vPOj6u/MVxEY
	 qIxGWkCw3gXhu8UtKz+0oNgjTPkTXYQidEpgzawPqeTFMo7GvUr7Am4ovwC6fp6E31foI
	 sTRhzfVtyFuy/7Y7JFxPOykPlLGv6rTy+OXL3MumAmPi1sx982zedMousI+c3TMX2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B0606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so1428816b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:44:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712279; x=1797317079;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4ZZCX8FPBY2+UFKKNVQq/Y9EW3eUPAuG6uEt0KkgdnM=;
        b=YHGOddS8xzeRF18BUSxLEB6mOsZGwpJ4OjLhqPE0kqEm4/GzO+/GGNbpcQlyeL+Jvo
         FCcD338Lghq2MRP4M9kz9YAREiQ4HAHS/MFUqsJaJlmAgll7g7WQA9hv1/3bUcdo2E3B
         acGwQxo6kIwSp6u7v9lQoreoI63eRwQbfIWhqIBE2lsS9vXeJKGfJxZ4HqZEAe0Tc00r
         4Tv6VKm2l1kNCCgT4ystNGACEK7ocwjuZv4sPNGn+14w5Z8j+g1RQ5tZjzwmVlcKNmF6
         PuhGQHIOHopH9YuYcbNKXeG8wxDnZDZlsNOQBm/iTGpAfBLYwfq3KupZbIwPYM+R6WUP
         8fVA==
X-Forwarded-Encrypted: i=1; AL+hErGs8/KqO2WouZC1tJcYtFhqG6QroFsM4tWKYSk6dKJ8LH0E4suTwlHZ00AjMvuAFF/tZzLr3OPdsCrKkLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZUhtLurU9827AiqwIHcflHSL6N1fTDXePIryhJRj0tF5mGpmZ
	QD7vW6PGsJi4RE9kcgsVTxPwnFMo4bnc+pdXjT7+vpWU3K1pcSF5HvdhKhDYtqdzvaA=
X-Gm-Gg: AZFdTZfaT1fUrVwuw9cJLYVIslJldUaIDdgcATy+kxUCIE9UsntRwc54wqJbO9WDYsE
	f7RTVA8lS6LQjn//A7AEXnJ8ZVAZuciC7SDlPH3YaySwguRfi9wfw1vYIHXbUbzvW+wFQYnLJ22
	AA4iKCRhOWRaG7gGOA+6jGoJqnlIjSPZzS+qWPPMvT6vXhlguL+Eh1GodLFI6JcolrYKCa1REIU
	nlZUyfC+Fy7P6M1xMI5c1OZCRhUrao0QDICS8Or91qMUE+e3Pv1lb21p5+tE0NrNCzI5ChD+tvd
	DNVFAlxikYBz2Fh8et/2xH5Y1TiK19X7uMd24FhyDCPlBJzOYMePKt+S+2z1UWwiEI2VVsd66n9
	rTbqmoSFebt4aUv6zUPxLmStR1Kzb00uJg/J8AYJtqbQqwmdWAhMwTF0nAFyF6y3ZQsmZgMazv3
	L1rejZnuG5WuI5S37/4iQoR4TQVnJ8xlICtUsjIxZpOHaslExn5Ns88f9Pbj9dyXbOXQl5uV1JO
	IfXq3HrthVeNnI5+lbr4mOvCHFzieZELCzfz7KlcKNMLs+Yywb4JhRJ+ztvX5Lu0coBTHoGtpr3
	pziiwUlPHL9C0TH6fDE55pEbfwFatA==
X-Received: by 2002:a05:6808:191a:b0:571:b166:3d77 with SMTP id 5614622812f47-57f2070ea5fmr13509477b6e.27.1796712279458;
        Mon, 07 Dec 2026 22:44:39 -0800 (PST)
Received: from [127.0.1.1] ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a839csm9573798b6e.9.2026.12.07.22.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:44:39 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
Date: Tue, 08 Dec 2026 00:44:39 -0600
Subject: [PATCH RESEND] serial: 8250_pci: don't re-enable an enabled device
 on resume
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
Message-Id: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zijie4@illinois.edu>, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796712278; l=2962;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=MIi9F8/ncnjFUtig8uRblBxIOKrpAl+zOWF2E88u4q8=;
 b=5NeQdqIVD99HHPU8MdqwQCQ8gK0Mfod3asaj4LcQNXiaCbIWH4jGFXyDH/YlXvOHCP5YjbLDR
 nUdEKuYVJ15DU8NxXnBT30DOrXDmmjvOVSmtPfBAlW/op7X+hCxy1RG
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=

pciserial_resume_one() calls pci_enable_device() on every resume. Probe
already enabled the device with pcim_enable_device() and suspend does
not disable it, so each suspend/resume cycle adds one to enable_cnt
that nothing drops. After N cycles, unbinding the driver leaves
enable_cnt at N and the device enabled.

Only re-enable the device when it is actually disabled.

Found by an AI code review agent (an LLM-based bug-finding tool
developed by Zijie Zhao and the submitter) and confirmed on an
unmodified kernel, without error injection, on x86_64 under QEMU with
the "pci-serial" device (1b36:0002), which 8250_pci drives: after five
s2idle cycles with pm_test=devices, /sys/bus/pci/devices/.../enable
read 6, and 5 after unbinding the driver; without the suspend
cycles it read 1, and 0 after unbinding.

With this patch it stays at 1 across the cycles and drops to 0 on
unbind.

The reproducer, fix and changelog were drafted with AI assistance
(Claude), then reviewed and tested by the submitter.

Cc: Zijie Zhao <zijie4@illinois.edu>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Tested on v7.4-rc1 (05441d697f7f), x86_64, QEMU/KVM with -device
pci-serial (1b36:0002), pm_test=devices, five suspend-to-idle cycles
and then an unbind of the serial driver:

               5 x s2idle, then unbind         unbind only (control)
  unpatched    enable_cnt 1 -> 6, 5 after      1 -> 0
               unbind
  patched      stays 1, 0 after unbind         1 -> 0

No KASAN/UBSAN reports on the patched kernel. The code is unchanged in
mainline, linux-next (next-20261111) and tty-next.

The reproducer is available on request.
---
 drivers/tty/serial/8250/8250_pci.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_pci.c b/drivers/tty/serial/8250/8250_pci.c
index 1dda63be6b89..e9b9bcc3d739 100644
--- a/drivers/tty/serial/8250/8250_pci.c
+++ b/drivers/tty/serial/8250/8250_pci.c
@@ -4250,12 +4250,16 @@ static int pciserial_resume_one(struct device *dev)
 
 	if (priv) {
 		/*
-		 * The device may have been disabled.  Re-enable it.
+		 * The device may have been disabled.  Re-enable it, but only
+		 * then: probe enabled it once, and every extra enable here is
+		 * never undone.
 		 */
-		err = pci_enable_device(pdev);
-		/* FIXME: We cannot simply error out here */
-		if (err)
-			pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
+		if (!pci_is_enabled(pdev)) {
+			err = pci_enable_device(pdev);
+			/* FIXME: We cannot simply error out here */
+			if (err)
+				pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
+		}
 		pciserial_resume_ports(priv);
 	}
 	return 0;

---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261112-c3-n108-d0b032fe21df

Best regards,
--
Weidong Wang <weidongw@illinois.edu>
-- 
Weidong Wang <weidongw@illinois.edu>

