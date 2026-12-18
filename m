Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566327;
	b=IQgaXALc9alC1VHk3daAtjei78hkWKF/oB8sYK4Kg0Dlkxr/RP4Q7v85GsNFkrS8H4yn
	 ciNN1nufKT2LxM+THfcMaCOfGXowxMU1lcBg1Lja1ldZ5K/rTqN42RbCkRV+Q0po/YkG7
	 qZdsLVbx0GLFtXofs0TFKohTyQmmWt5n3XSgxyg3Bbkb5BWCkg32qloQWgyGsE2l80/cg
	 OKd1xXNXEY8jgCCzX18jZNefIOe7z+b5xZKXliCIK9W8rH10HTJFPOOpdDiA3EOCauId9
	 gQ4nFtzG7oegZEQbjVlozTx9gmy99Me6Nljp8OU3cV/QUE4fJVnXUxkHgoav3vXVUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
	b=shnsxJeOTWXaaGBNE4Cd6+pzksXUx7gD6nf5u/M2Z5kka+8EULRXaVj+Mm1yJ9H8HBQG
	 cMIDK1l2m6F28l0yE6psx8oQbfPB26vHi2USHXPAud+YNg3HvQsdJKdsN+Vtbetm1llNp
	 C4TOQ/QZRWA+j3OYfeFGVBlhsuiHdVGK/63GHk2lhRPEfN5OeR9msauinc0pMJUb7/LAB
	 g6Am1VIhFTPaT/m77vplmxCxjOHOQbV4XnvnctZXH3n4g8RQyhWfuCZyXK4yGyiTivVQu
	 gHXCSH3cvBcSm1Pg6uTjEGL9XrGkKWh/jwp7QxllPpWQ+ZiLhD/9Q63b5y6afSrJB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6867A606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6867A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1470722eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566326; x=1798171126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=uLDr9VDqg4PhYXCiPfCe18EJQxj6ipv0edJcE7B2iH7xeovoAtSvQztAGah5rhl4IM
         rVFpbz8ux7wJi42cn0wkKdxJOQXg+lgiSw9vDs21s+qUHc77oX92OwV5FNt4Y/GsDwiy
         NFa3Rs9eRPDRNtN2EgE1vYqzJGjOXol/cF1xnEKmQD9lLwhyPf1gmeypU7/eOQlH0iPV
         x2RWVAYJfEsLnZxqT5RAwil0jL2AtWtSQg2QdzY77Cg3Yz667NfrBN0X+FAceBygqMxF
         Um2c9rVUB+paEJUpeR0eQoQq6FOfFwIEdWuhPVrERsUZdLtU1iibWh164F3bDj3B8jGV
         76Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566326; x=1798171126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=BgT3s1mqOKCrPcUfi83OYWmYmWoWfN30mjJeObBlTJibNgPJf/u6dhDMxLJSqlHwLB
         DVeArIktKAX2/fwrdaAJxOZuWjG/2bbBePqPGs22aEtSSUp9v0WY6Ptm7pVLah4rKjp5
         wyYO70Sfu+bVzu7IIYLe0EMpLuRWyA3Ag8O0x3JVeBKHIg3fTeT3n6A0rsS8Davd0X+q
         gzu/Vn9t3NpHZhfH/G6ZIJ3Dm7SKyCcK9E8nPHmwmDiIp+9QXwovH4u230zt0J8+9l79
         iPbToVrVFdmgei/WgA9SfI560frX53I4+CwsNMvgzDmDKwWk+EZ5mEGJw9hL3HdTN58E
         tkaA==
X-Forwarded-Encrypted: i=1; AL+hErGB1G4Yfe2k+QAU18DNQesjWEX+afPSmzmxDfPDpeHjRJUmWSVqKE9ss3kH7Qft5EDdhjEMaHA0ljRg6B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLI1q3AHw5kWRGrwFXSKZ0h78IYa0lDGY3k79Q6bRhU1VXNqG0
	PcmXVQw6qzV4NQnMDaIhIDX34y7sqON/rzq8dZnnaFI2KYoOzvYh5JRy
X-Gm-Gg: AZFdTZdd78R2NL1VoOY2Wx11Y6b6i9v4yIYznuPiuMbsMg8de426cr2OeF2dbXIthJ4
	c1eWg9Strk/rKnzOQ3RktHBqB7FX52KTDpaC76c/anBE4R3tmilrsMERRfMV6l3QIfOKS3j24o6
	dP6VJUkFDpeuIctA0QXJhcca/aV/sOATjSTa3xKwY8S3rdSOtAPFyJQ6kcsPgi4Tg0p2bPEdHu7
	61/1ZIWtoLJs26mFHQxPYfeY23gaOnvhea2dzfArKgWH0m82/hnThpyPFt7OqstUr5GOPw0rbNZ
	Xh9NzRznPEs3/LVIkmpl5IomNCayGhSmRflvghjo6lIuGrRPPdHqjkfaL/OzxIIhMtQ/mDkxfLR
	mKIo9cZtr86Vii4rRQr1H4y04LA1M4rKMD37I643S4QTrymc+rdRz+8fhEUGhuhbATRNNA8p1uH
	399WyYcc5nCayXjRAXItOcI8kY0izqB1QjXddMmIGm0jODKP9IKZTEiZC5w2VSp4Di+Q9sxo5jW
	ov/fKXp0AmN+8FORdFDlXXi+trYcKMMCNOsXk2jAmgjWVRw5kuwqHnIybbb2fy7VHh4cvUvz51w
	6C3e3ZmKGum5L8bx95FTqk/gTr0OaE3sH6AuLRNUfwh2jFAzwACc0vWnv4o=
X-Received: by 2002:a05:7301:2f85:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38a725f2a67mr6321548eec.20.1797566326019;
        Thu, 17 Dec 2026 19:58:46 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm15128381eec.16.2026.12.17.19.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:58:45 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@ti.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Date: Fri, 18 Dec 2026 11:58:37 +0800
Message-Id: <20261218035837.1345-1-xyangxi5@gmail.com>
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

cdns3_controller_resume() calls cdns_resume(cdns) while holding
spin_lock_irqsave(&cdns->lock, flags). When power was lost during
suspend and !cdns->role_sw, cdns_resume() can call cdns_hw_role_switch(),
which calls sleeping functions including pm_runtime_get_sync(),
cdns_role_stop()/cdns_role_start() (acquiring cdns->mutex), and
pm_runtime_put_sync(), triggering:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 102, name: busybox
  preempt_count: 1, expected: 0
  ...
   #6: (&cdns->lock){....}-{3:3}, at: cdns3_controller_resume.isra.0+0xc4/0x130
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   __mutex_lock+0x62/0x1090
   cdns_role_stop+0x3e/0x80
   cdns_hw_role_switch.part.0+0x32/0xa0
   cdns3_controller_resume.isra.0+0xcf/0x130
   dpm_run_callback+0x92/0x270

Move cdns_resume(cdns) before spin_lock_irqsave(&cdns->lock, flags) so
only the cdns->in_lpm update runs under cdns->lock, matching
cdns3_controller_suspend(). None of the role resume callbacks
(cdns3_gadget_resume(), cdnsp_gadget_resume(), cdns_host_resume())
expect cdns->lock to be held.

Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/cdns3/cdns3-plat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-plat.c b/drivers/usb/cdns3/cdns3-plat.c
index af67e8bc160c83..c33ec853a5a03b 100644
--- a/drivers/usb/cdns3/cdns3-plat.c
+++ b/drivers/usb/cdns3/cdns3-plat.c
@@ -292,8 +292,8 @@ static int cdns3_controller_resume(struct device *dev, pm_message_t msg)
 
 	cdns3_set_platform_suspend(cdns->dev, false, false);
 
-	spin_lock_irqsave(&cdns->lock, flags);
 	cdns_resume(cdns);
+	spin_lock_irqsave(&cdns->lock, flags);
 	cdns->in_lpm = false;
 	spin_unlock_irqrestore(&cdns->lock, flags);
 	cdns_set_active(cdns, !PMSG_IS_AUTO(msg));
-- 
2.34.1

