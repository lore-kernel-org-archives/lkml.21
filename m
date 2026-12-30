Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651244;
	b=VFDlgIxtoUIsluTAC9Aw6CnHRZyRIB4rIAtfuYKC/FNUp0ZYT4BsbjM+SP00tv1Edshe
	 GLIRB6yCORC7+oBc+6Jotn2vc2ii5qp1dZ5RcduHr4CFp2V+L2HFECLHJuVn8Ea0GD1ui
	 nPj3Mox+Ud9klGTnbdooo/I/X82HU1NTzhsQ2neEebtFCePaVphttXnGLtkLg5KD7c15N
	 /wy+aAg31zeP86n6B9dbIjyrwr7k/E61Os7o+T8DbVVLRHa3eo+W3whK78uP9QBWG7Vpv
	 oiH6FAZtIFDrVN/vA8Gt8+IMJk8UjGvoAbVjey1JWNcwomkvDFPw9JtsyV20yH/cCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
	b=B1x+NDwdqPQOlxmgu14+oi5nGUExX14yiZQdiIqHLcCA0+8PbpU3HdatpDfrueJYKA3b
	 M3YwZyHkb0cMJXd40eZQC/4FboC3FSQJSClHniHvCam/+XRLdWRIpJO8Uo0iCzNnOCaB7
	 Iroy02g38N6ER6OGRHPCrDOB+Fdgl214hRs+oEL3l4EbD2mlqk1wH2nga1wc5aN8iQqPp
	 9bL7NzmFdcwX+N5DIcKhHOwBaqgAh73L6gYsQWdC2C8qbIHDW16InewJr6TzS5IVYulIC
	 iNNoiUHIzQSnngnmYyr4hQZPXR/ceU9aFTaIMSfnlH9VlEFbKEZdzXHROHCz/vgcpcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrjBITWt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FC2606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrjBITWt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so60456785e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651242; x=1799256042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=ZrjBITWtNnF3Vi0vpHHAqznB+m+nQYPmuYDxE/j8inzG0HKVepgzNwekEohqlBrgWw
         UihFC4oWTkBsgldebD6O+Rey0kw00hoh3AbXoSZzk0DsrfVkMlK87spht3aFacgcliaV
         TwcJyti+0BqEcF+zfHlerFUIaK2j9Zge6dGg48Ew1NjxG6ZpsOEUG2dqQ+XdTu2EN4ha
         dnT2LabCGooHfS7f6qUCH2UfA7+4281ORx1IW4lRqrGdu+zqQzBWLcZXxtVaT2OCbse6
         Kkzc8H5lg4BinYdY+QRL0Df1N2VFbcikWiSzajENKrUkDAMWGLxJDH7zZcT8btucZMjE
         NAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651242; x=1799256042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=OYikX6xR02dJ/q5blrr3p0BX7vHdMkIGC8g1LsHd97d8TWNmmUw8j1PrvVxGvomrv9
         su091hLVtwl1gx0sIjrAMOYUHyLa2qzIq6D3cdjWNzgTNqCJMc2iow9tix1WGeb0hTM6
         572EuvSdKu9Gfn5RA9wPVe6HvzZ73KHrm4s+lMzZAKbcpiaGGPXCTOtdNl5C4/b8rizS
         503rXcwl3s6tycwaowejVfjIKv6Bikqm5rEQV+DzZY+FH4qvTjj2EcvFf2r9rPXCOReI
         cVb/WqN/LMnnBWobqPBX9Re8T2CnLE61H1CMjXiqVvwJweOpLUm7qe9AkI67ckD6HO4s
         JGjA==
X-Forwarded-Encrypted: i=1; AL+hErFWppLx0zh6WJ2pqrESQvR2KeLjjBQpNGHobkhGTTIE1mu/eL8GN2n5U0f7spB95Xuo5E8YTy6XoaUFnqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc//xVGVc9QSEsw7Ib+HSh7I43o4A31/6Vki0EHmYof8wP5KNn
	3xmy22Ws3V+Cr9Vy6O+Gzn5uIHtRXWOh///rJudEmqpz0/Z37OulvWFKF25e66R9A2Y0
X-Gm-Gg: AZFdTZd6EgIyUDuvq1rKldBi6rP8ygmLxoHsYcNYltGXhlwwcwUc8SQTMuVxnWWweQe
	+CaN81gSRzG8TbBufbV8k6FOWk/vFGT0qXrA+vHcsW+ah4arxIoCuePzSt2evHbjGHYucVqumTg
	Idbq+hLWgbWuX34QhvfDtyZZSd5iQijlCseGi5NZ/3QQOXElNvEzoYx4AYl3GQAIN4Gj4syIzh5
	yiE5idunQiphqZ56p9BtK0rezkbJrT1rjbna5woFIHzP2TwBEvQpbrrAOLRWziebtu6SHDioivM
	Ict5IsQpvG/VhFc8kwMa26nr+ZSc1+NH1jVHOcKLqNxuCHbZEPh43jE2SJCTRdEQAUPwuM68lOA
	RRfRaAD1MMTlkaNs+Gh5NR0TXgWwGj6ulM3o0gEQu41WwJmyOL3O4Ht0La3qj+OaOpqnsrJ2VpN
	LvoAS5ARo7xQjyOE2tBN4yelnTTC7Q5V0a6wmluKng/cXo/dVb1oyG/G8Ah6z1MPrqK+Pb+CAPb
	YjJFcp5XNSCZ+6hmdTuHT1cwEeCENFV3e2JymMgYX7elcWyojHWnKjJTSCvdQoWqhbd2AHIrra4
	OJ5Dus95kfxBqQJy4eVNXUAKD+TgYtDbhJdJvANyrjEJRQ6AFtZY3kNtHsDcI+yCQac3NizMBwH
	3HT5EwhswAgedLRWyUXB/8h2AnG20XKPONvbTCd/iRRLliDLIoCeRSaO4B00AdzbuPiPtBjPqI4
	xpIXtR4H+8kFST46Wijm8kg0VWhq3d+AmPAvufjkL4P8azvlICayalU4UIMZLrlvSWib1zQVXrs
	FVZfLGboxliqRpBVA==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr439439225e9.35.1798651242125;
        Wed, 30 Dec 2026 09:20:42 -0800 (PST)
Received: from sissix.tail48ca4.ts.net (brnt-07-b2-v4wan-169550-cust213.vm7.cable.virginm.net. [82.14.128.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm749901775e9.11.2026.12.30.09.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:20:41 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: Eugene Susla <eugenesusla@gmail.com>
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	swilczek.lx@gmail.com
Subject: Re: [PATCH] fs/ntfs3: fix ABBA page-lock deadlock in ni_read_folio_cmpr()
Date: Wed, 30 Dec 2026 17:20:41 +0000
Message-ID: <20261230172041.1536718-1-lcasmz54@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261013184728.665956-1-eugenesusla@gmail.com>
References: <20261013184728.665956-1-eugenesusla@gmail.com>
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

On Tue, 13 Oct 2026 11:47:28 -0700, Eugene Susla wrote:
> ni_read_folio_cmpr() is called with the folio being read locked, then
> locks every other page of the compression frame in ascending order via
> ntfs_lock_new_page(), sleeping on each page lock.

Hi Eugene,

I hit this on 7.4.0 with Counter-Strike 2 installed on a compressed NTFS
volume. It got stuck in D state at launch, in ntfs_lock_new_page() called
from ni_read_folio_cmpr(), and only a reboot cleared it. With your patch
the files it hung on read fine.

I also ran it in a VM with fadvise, pread and mmap readers on an LZX
compressed file. Without the patch all three hang, on 7.4.0 and on the
current ntfs3 tree (1d02cfd37283). With it all three complete and the data
matches. On the ntfs3 tree Zhan Xusheng's private mmap patch was applied
too. I used an LLM to write and run the VM tests.

Tested-by: Lucas Zampieri <lcasmz54@gmail.com>

It still applies cleanly to the current ntfs3 tree. Would be great to see
it picked up.

Thanks,
Lucas
