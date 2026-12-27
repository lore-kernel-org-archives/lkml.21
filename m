Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384939;
	b=3rQ3feLOWQl7XrSl9sZQm4Tlgng8svgQJIW7UGldreK0tZ9ajPmiQX1+s+67wmiGtLPe
	 UGUJwDuqHu+RCiJLUZo5vZ9zLzHqjxf2mRY4IxP3DNPmrSd9HnGsy69jnm5e4TLbEt6JW
	 um5fc6ppRfe0gfLwdZ52PnwjR26Vgro1N0hUIewIrdtXVIwtw+cogUvYYYNgqb7bdF/Ol
	 8Iwwg8TSq5Do+ys/3bJRUKbNilxxf4IzMJApwPIfZ/YSZtKap2RrRUZe93HYjMd8L+MQz
	 rEq4r0ZXG7DDKoOimUBBT865XI2aWravI9ZP61XJMIi+USdBfQqFcSkJ3Ra9Tnf29NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
	b=RTF02s0ot+kzPSDQLR49VbZLFypGUnnENc9JaeygcRGWgy+hRv9nAX7dytpPe6eGa6kK
	 t/iTBewJWbwKULMqQqU3uTJAz8zoIW8yl5WQBOqAxvtUTOxCD/j8adncoY/B1la+SLpUu
	 SE2DJdZlhGhBka6xHBsliv8pb3NHtucM2LIJSRiXCW+m6GBDft45rQRisqt2AWYq0yLmq
	 THkBjjcBdaLJmHGt6FAXcf3ZyWHAqPgoBfH3GqJVo+PsHQweoQkcsqb2UU6o93gL8h5Ej
	 bBroGB/DI01Sk64uf2NzztMKJ+xWHh+jSxyCPS4JbdY7r1w5kg1onQREfr8RnYfNvdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EInAQCgW;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1085606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1085606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EInAQCgW
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1388241f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384937; x=1798989737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=EInAQCgWoas059/+iFuIl1ssVluoJJW4heWwbYui2f9gExU/5cQ08n6Hvs/cOT+F7L
         3cqNn41J+LZ7UePPlW8UWx9oRProU5LAnJQwka3bXrTBH4suPAA+W4+4HXXpgqGr1cCa
         VYL7nDx92+q9s3mI23whoaN0PEke1KQJmFqxHqLgNpETtj4Z722VNrXJsWPbIDF+Ss+c
         Se4M2Lpg60vjsqPYx6f0xQLkcewa3G5mL9h+hpF10bJopCO5wyjxeoMugHoUaf6HGKmU
         d1MzeKLCer0nd1N7Dz/29jtugRcfhZ8YheARFzevhxXQLcjt546YNdaZPhsjujwix3MR
         bJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384937; x=1798989737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXXw0gfWF+1nrmCXWwJNE4Kx3WHXYzNsH24ve5iZFzs=;
        b=QKy9w77Ab1HXf6I1qSfw0YI4Rv6FEnJS3gWbvfww0BKkneCQRFlBDxEE4Lpl9RV1ej
         EMAx2e2+U6LOuACm1jw/3G7CNR4wCKGUNA+5Vp4VUpCPp3r0E+jxtoJzuBNNzk/NrMCS
         Q5GCh/CtkYR2OfcwArlOSa+hZN1JnJcBSZrUObNhzRIX6bQf8mTkMd89MESqMCW59J+3
         sg0PXlV1imJMhITJ78zMZouoATwtU2QYTug3epVU0zM8op9KBUnIndp9Zcgq+WLEnOb7
         KfNTVtYbFgL6VHI+FsJYhR13X+9OCERlnFCw3/T6jLg6mIwZ5SmQojSz/GeUFwVNZumM
         bUlg==
X-Forwarded-Encrypted: i=1; AL+hErH9PPHt455Xd88NlXc5PZP0E5gR0W9Hx2zztOGGM7ELaVpgwczK2tccEjq/yovJA0MoPArCdoj9k8IiyWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ8mVCYarTYYIczWQrZLURnHhzzUxEfD30XiYSn5CiovzcZYA0
	c0qD3H6UPURERwsAXDRU+oHzo11f4tBgahKSQ6zGmWPIZT8xWwUxvh+r
X-Gm-Gg: AZFdTZfMrWNobLkR0bbtN5aHdET+neDZkbqETu7+dvb6JZPri1jnn5m5AH1podcJtHD
	oihm+MC0qzxiAdaIrijKHtxMnnZI2ty2u9ZaJFi/ypnZzfd54krL20qEWbR1YiLAuJFYr/SESRc
	7SHo7RoOc/aCsfBPymYA0OV+3zaoXuJc86/M06YEz3z1X+4svRpOKSdE/Lj11jZHZecR7uZRC9E
	1Y5NSCUkjQh7y6Iyg0l708ntc2XFDvDFXQDO4mV7kvZD61EY+TfOaF3FKgSmu8AJye0NrZPTcJC
	s5GuhNWOqrLFYBrxrTl3Nv9ArpGabfqwO1S8oiefAi1EhaLvWWUHUojduBKsm1Eg3OOg5RLv8yh
	1dGvqmO1wsFSKpVuSey9Ufd7hVAVikNnYY55yOH/ToxbaSekc3KF63GENYuPq0a+jSrESi3gGG0
	do6a0xJcPVhBQzSB/xUbzFTJP6ycwQkLbhdN7cNskDBh9PP/AX+uk0nuDdKiywYKAQGeDgHU4yy
	SxzKpO08rz/Oq45OwUlYR+JkL661dvcbS3n13OYdL75i3YiJC06jMd9XSmmIWdkS8LBv5TWaSlF
	0/Tk7wbI6BjHvR+d2dCg9ILwB6hFWNTnkEXRyRUScBavvZI8YjZx0J9d4pO/rqkkFd8YlPPVqMT
	ZRpo2EHMzUv/4YMSTuJS3QwjxEEr0HbcKI3+7dOXWOTJ2+p54W4AwqcAN9y90wLEZzxfOJUGeHh
	wFtpD6/hHKN8J/aN5ujqXpLvyZqLL/+d57d417uZ72STXUcx5OUCFyOGI9Gen1ouUpXpzh9Y9Z1
	g==
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id ffacd0b85a97d-4f1377f71f4mr28385682f8f.30.1798384936836;
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm13126879f8f.4.2026.12.27.07.22.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/e6500: Do not release the TLB lock without holding it
Date: Sun, 27 Dec 2026 16:22:14 +0100
Message-ID: <20261227152214.24173-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The two threads of a core share a lock for changes in TLB1. When the
kernel touches an address that is not in the vmalloc area and has no
mapping, the TLB miss handler gives up before it takes that lock, but
the code at tlb_miss_fault_e6500 releases it anyway. If the other thread
holds it at that moment, both can write to TLB1 at the same time.

Set cr1.eq so that tlb_unlock_e6500 leaves the lock alone.

Fixes: 28efc35fe68d ("powerpc/e6500: TLB miss handler with hardware tablewalk support")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Found by reading the code. In QEMU, I set the lock by hand as if the
other thread had taken it, and the handler cleared it. With the patch,
it stays set. I did not test two threads at the same time, because I do
not have the hardware. The patch does not depend on my KUAP series.

 arch/powerpc/mm/nohash/tlb_low_64e.S | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..58e3bfc33 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -436,7 +436,7 @@ tlb_miss_huge_done_e6500:
 tlb_miss_done_e6500:
 	.macro	tlb_unlock_e6500
 BEGIN_FTR_SECTION
-	beq	cr1,1f		/* no unlock if lock was recursively grabbed */
+	beq	cr1,1f		/* no unlock if lock was not taken here */
 	li	r15,0
 	isync
 	stb	r15,0(r11)
@@ -493,6 +493,7 @@ tlb_miss_kernel_e6500:
 	xoris	r15,r15,0xc		/* Check for vmalloc region */
 	cmplwi	cr1,r15,1
 	beq+	cr1,tlb_miss_common_e6500
+	crset	cr1*4+eq		/* lock not taken, no unlock */
 
 tlb_miss_fault_e6500:
 	tlb_unlock_e6500

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

