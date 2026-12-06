Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530513;
	b=YVLQTiPArGR4fUtWMkMLxowRsamZYwqWAR5Z+hPNSS+ahK11g3KQp0oQHZ1WAawe+nuC
	 U4gMvKJdZWm2DrWxDzKfERm2/petHTcS6D+YDvES29kzKcVOsYCHpz59lp31EFW5OV7qP
	 cDPSWtMfgeEkiR98aOrXD1v7xHbpfEcCthfkuS17OqccYduyUAgPfurLEMTvwBhZ/vCoM
	 t5vJ08ye4wC3+cCTbsF8vd0NpL8/nuthFyu7LPDZr0cmB9VHSTJPmXs4MJy0Wgw9jXR43
	 zqjWP9SgwX8xiT3T1QGadUrGMcDFcMlexpVRyrld9JCOMAmqvYkoPSc6HObL8+sXrtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
	b=OoHhLpbwHYsP7HhogaL+GIyVH3beCUtce0WTlOZiliPvHH85TwqF8W5Y0bhqjClnC9Xp
	 TbgrnslaUR8oI58QyyfVZMC3+8aHmpV1PS5IhsO+5YmnGFP0H37Wz4Bq459VPIxEFQRsh
	 286NRqsFCVR6jemnax+bRzk5cXEKqxQnVtTljNoE4m7Yl2JtUKc1YNl1Nw6gtId+/hrzc
	 VALALKhB9hH2bH+sSGCeeAL7L1j2Y71nba8KiEvwN1SmNk5FmbCCC3ohrpKQpdh6mGVrB
	 IuZ81zDlAfgGrzBucYosuCC7JJCju4yRkqy0t+4Bpbor94pS62orQEuJm2fTqZi7CcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jQCqFZuR;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B7606A330
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9B7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jQCqFZuR
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4efdc8c20so13502247b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530512; x=1797135312; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=jQCqFZuR+bLUOBL9DJTe79iyF/FlXmoJZ7MZ3kF3whIVkezspZYCDkCnvr+ZV/gY1w
         ojldJBgKs5aHYWFBeUBBr1PotKh/A7NXxKne9F/sOc84ClcsJ7QlWZop1GU1BU+MNBre
         /hTFJ+7Kkfx5QTEVg+XwN5GM+pN1cmCec7rm8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530512; x=1797135312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=oBux/J62jqR2hSGHrkAOQcGrX8CfLb7QcKlJ8vXhP970T2Yj/jykiicdPpjAc3uYxW
         3BkQtwi2gLAlrNSDSELw2K8qMPLxkJAIYTMOP3gkmov1F1VGF4K8Z5EhH+y3rhYNloeQ
         gmHSsYwM8ABWu+/s76hBll1Y7wHx7W2o2nvCxdeCzDIgjZ5rvm4wraoJJBTW8wOcUx6O
         395vcx7q1fdeA1Uzj+FSt6z8JhN9TLOoDCA4uRGdAgMbuj034RK1LxcZj9APMV7ohk0f
         BIz6DkTPaUV3VSZ3br1kQhkF2JLMVdMhez+64LO9RYXVGNS4pVy+ERSJUQkQHxFUNcqC
         qXkg==
X-Forwarded-Encrypted: i=1; AL+hErF0xNRhVOTVI5O7OAfgZ7dcKEyETIcoKTJ+griN4XwwVnIEm7c9LG5xLlC33lRAI6M0jo2i9dhdHoZZ5Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSht+6DZkUVajrcOe4npz5uuouDIfwiHMOqh6EQX3/ZpUdoVWP
	gxSIohtY1jWCxaVScf6jhOPJWNoHD3adjN8ojrnZ05Fal1XFf9tvX7MAiQjHU7ztjuM=
X-Gm-Gg: AZFdTZfOD7u0pRWZNTac0Dc5iBgBrCUrhgF1B0ETeMJ5q+eV1ELN5HCKi5lqZFnGR3i
	nYY1hvCv0BSrwrhI2J1c2zPfMnh/tM+ZgDM9e5N1M6J8VEnefbgwrWS4JhggeQ0rX9O0guH/zWg
	YBXjmUrnmVZOO9DvbbyKxeIA9TR9tXqE4iu0pD2idp8Ut+DMOF8TpB6xC39HCxfu2otOwBMgqtu
	QI2l+yD/1a+p7JKYMqs32JnfMI4nXEEqUvnXkYHXzKaOFtHQ5Bw/o8jvNXVvwMwxAHzu71VD39c
	EKenQSQmek/YBM976jxJGLzSvmlI6esJtl6Xni7MUYx48F7OrVMxIzkXn5G23CVk4sFkcNO9MCn
	4ndTAucsBcsOyfKTI1xkYlEqhv29QlUqVpqDjx2Mc1kd0xeOHq9J6R27LH/TcZ0WnNzx0NV/GT9
	hY/3D4xTMAeJXdNAk/9XKHZVEqJixxybbUwapolt0yTJrBGrRSwwC8MnA/IO63DZBw8aVWJv8WY
	4xLNzHJ8MaDpgU338riELP0+PFWJAzgXraauRkJhIdy8K/2DddDjsioBAjT3C+OItrm8AbhHfpM
	wrJj28HsTVDBFii1XoJ44WnXtCDcN/A88MwOgpQU2JwphFzbhF2d9WxqqEgU7/9r3YxGJEs1zaP
	QAsEcj+BOaALh/3U0SheykmhZrsHR6F2I8+6Ri9nI6gv0sPThFSLi+GYU+OAYET4/Sre77VMdS0
	t9gDHspVaOp6lSK4QfSZjcEFi85hItYHPaVTt7RtLwpNNNKZOl3icmS0b5DPb2YsSRTo/IBJis8
	wAvEdkPtN4srlY5d0E2tE4=
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr32123287b3.52.1796530512276;
        Sat, 05 Dec 2026 20:15:12 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm29075097b3.7.2026.12.05.20.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:10 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:08 -0800
Message-ID: <7245c6002eb6c29d2792ac55def190b475f439f5.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] kho: don't use is_kho_boot() to check for inherited
 bootmem
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

On a KHO boot, kho_init() adds the inherited bootmem areas to the CMA
counters, as nothing else counts them. If kho_init() fails, its error
path frees the bootmem areas that kho_reserve_bootmem() reserved, but
leaves inherited ones alone, as the kernel is running out of them.

Both check is_kho_boot() to tell the two cases apart. That doesn't
work if the handover fails. is_kho_boot() is then false, but the
bootmem areas are still the inherited ones. kho_init() would leave
them out of the CMA counters, and its error path would free them with
free_reserved_area() while they are in use.

Nothing makes that happen at the moment, but the patch after next
does. Test kho_in.bootmem_phys in both places instead. For now the two
tests always give the same answer, so this doesn't change behaviour on
its own.

That later patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412..342099d4dea2 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1901,7 +1901,7 @@ static __init int kho_init(void)
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
-	if (is_kho_boot())
+	if (kho_in.bootmem_phys)
 		kho_account_incoming_bootmem();
 
 	if (!kho_enable)
@@ -1965,7 +1965,7 @@ err_free_kho_radix_tree:
 	kho_radix_destroy_tree(tree);
 err_free_bootmem:
 	kho_out.fdt = NULL;
-	if (!is_kho_boot()) {
+	if (!kho_in.bootmem_phys) {
 		for (int i = 0; i < kho_bootmem_cnt; i++) {
 			void *start = __va(kho_bootmem[i].addr);
 			void *end = start + kho_bootmem[i].size;
-- 
2.56.1

