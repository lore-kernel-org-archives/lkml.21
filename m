Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108431;
	b=AUM090qBCxq1mUO9U9F0lluPYt6hcHjFEMnjg1wREds7Psh3HtyAn84c8jJ1wYqA7GjD
	 7AI9LM0gQ64bQbiZPOZiElBJ4mtaRC0VOb1JKBtaRQF1TqqrJ7SEBg8/VC02QgL9Tm7ul
	 m7JuweOcOoKm3UjgiO6EG2V2TwdmzDlkqMVLW+muFRDvS7sA8r8vt7MkcOB45hTwNvYZi
	 0TzSntvqvvDNu7zSZXwm+WRGZJ/FKCxLz6PmVoRKUWSiRPVvuKJ0CFyt0rlSwe0OIjVBG
	 2izMuQ58gZaAnJyV31jho0VR/mb23Npc/fp09ETjoI0gRvPOyMGvczg18xbDUAC0BiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
	b=qYkOLfvmeUwoI5ZNYjmDdJSx6s2enSEJvIXcAlVhIsdmi0xtYddhGyeSye7FVB315oLz
	 R80rgewI87WSRmidlj0yAtNsdbdSblyBaFOb6pglQoQ3NW4tsvwp9tw4IG885BmJWIAj0
	 hDgChgyj1eonH5Sko7YP8pIrBW2dHdDHT++h96UNXi+cA4SzI971TsU79hs38EljPQoTs
	 ans8d/kY9/rletVHPeE/Z8U8g9gqV/m9pH6jgFZpqK3qgO0+gfcgjUCpLCZCuku5uGcmA
	 70aec5bH1NtnwdzjVx1rq6y53lF0JS76M8tlyE2ravXfDW4mU4Eo/7GyItPP3l/G6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfOnC5Yi;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7C6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfOnC5Yi
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso4900576c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108430; x=1798713230; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=gfOnC5YiSP3p7nrkElk00kBtddFtNMJqLvZ9zfT3ur7RK1TatxRJ0txNZxjg6fjdLd
         qVtNGALWtFoxlSHqGaY/dlGjZhVNbr0MUKvCa5BCWkoTa4VGv/KM3QNnQdM6/+k8WTQM
         F5V4l4oYP1nVpTrVvOGwVsiz2nXdFOUviy0lZsqpZxTMO43hFqaqr9/W7oKahg0pc+jk
         W9lad8cySzOFJeKU/AZdYYi1JnmVPXTnZZ2BjicnI7xNPjR4FJvqRdakAvwGkt09Vp3u
         b5Af57QisdzL4NWXrGJxgnfWkzcxSajWoSouNd15exenoeIN2hWcE/ddzdbqCJORBwEy
         Plpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108430; x=1798713230;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=DVlKRUD1FrwO92CecTx3EuhnjA2EmYGNXxt4x16boybftvanum0lxC7VGH8DODDuAc
         QM1l/d+/vaPrRf7AmQwzrLObx1xpqeWUQoKGthVoUkF9VS4NICrR6MRcgfMQzm3p3Mxb
         xMvX1Uaa/rjZYhnTOHc6nQb++0rYV2HWX03Q14hm9gr84ltWuX2iNgOXgJJtk8zU8alS
         rpTBNakVFouL8BKssWh5PYfD4hHKi8gLNuLQpAn9Wz8rs70qnuyP3/5QmOvLKetNq01G
         hPR2fHCT5j+Cd22DBC7sQwBeZSWuLCeUsl5VneQKa2Un/FIxROwd0QMoYhKyB6MaudPI
         qWFw==
X-Forwarded-Encrypted: i=1; AL+hErEC/xWLNl18RTt7G2HSTYH7JGrDU3a9+P5eGN/CjZlDxncxOCOXRRO5SMAhPkBOclOAbtHF/MrPrCyvbg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI9Mp0ZQCVE5Zb30dGZa1pmi4gLUeuxktUM0aJyqMolyIkmYIb
	Xwq9NDHA9OH6yyJ6dqEkISg5rDezsfuL4zXyxxkOgYOHncNyKS4Svn8CwSaYm94mbrvS6I/I
X-Gm-Gg: AZFdTZck7ValECumjuKFvT7DJl5hWay4s77rRGR+KxynhOZf5RpgGGWUs1DvMY6gDF4
	PFU2dGUop4qszfGVQJZoyd3RwwNN2l87ZaHGRXFSEZ/yEh1MHH5/o2tO4eoDM4SmuyU+wPcc6kH
	Udo1MsB9MbSxFrOb+pU03INhI7xQ2ESgW+0AKgD1WpQAjon8Nm+PS40xpa7blQEq2mTg5sG1+Nt
	Q26dtKHg+5PBy8Yskqt7oiqN9qsu/rqQDmf7Ia9RBKIJjngqjKrIIYBcXSNtjDa8im2y9gHsh/c
	mokGwMEfNpsRYXoPHUtlPxkBcvHO0WXCclfH7ZVEWu7Zi5zBZMRSlpGud4WBDDYD+a3Cm4pOkdc
	oFzbvAecaLmt3p25sQ9qRW37161ekQMi8mGL/Fia3unZRsuxO7QnOtYbweWou05IKkRwLx0IxXE
	bB0N05Frq7bFsFwRmVg4loSs8V3rEXcMwfdkCS8wMmeceYrzrqHQMKYa08byb48j2zWxgU2LEax
	XZ50XPtd7SCeikBp/HPvZynLRYMooJwG9Cc1owiXBQ1Fzt/wmOckqIOAc1iviILRg7P22Z6ete/
	seaXA5eODAnr/GXj8pnrX4aYM+A/VOwRD13KKF1PgzxUGmajMNk4vkNOlifh1gB42zzS7AYrxST
	ck82MnL6eeeJEzc3AJ+PANLRr5Kj544PHlaOu
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr8925885c88.8.1798108430235;
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm52221932c88.10.2026.12.24.02.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Baolin Liu <liubaolin12138@163.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: validate index END entries and node VCNs
In-Reply-To: <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
References: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
 <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
Date: Thu, 24 Dec 2026 18:33:47 +0800
Message-ID: <179810842743.68832.3239460806290244682@alibaba-inc.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Baolin,

Thanks for the careful review and KASAN testing.

I completely agree: checking INDEX_ENTRY_NODE against the index header's
INDEX_NODE flag for every entry in ntfs_index_entries_inconsistent()
covers both separator entries and INDEX_ENTRY_END entries (as well as
unexpected node entries in leaf blocks), rejecting malformed blocks at
read time before paths such as ntfs_ib_cut_tail(), ntfs_ih_reparent_end(),
or ntfs_index_rm_node() ever see them.

I audited the callers and length/VCN invariants when dropping
ntfs_ie_vcn_check():

- Checking the node flag before ntfs_index_entry_vcn_inconsistent() and
  ntfs_ie_end() guarantees that every entry in an INDEX_NODE/LARGE_INDEX
  block or root has INDEX_ENTRY_NODE, ie->length >=
  sizeof(struct index_entry_header) + sizeof(s64), and a valid
  non-negative VCN that does not overflow when shifted.
- Since ntfs_index_rm() only enters ntfs_index_rm_node() for an entry
  with INDEX_ENTRY_NODE, and every ancestor block on the descent path was
  validated as an internal node when read, ntfs_ie_vcn_check() and its
  three call sites are redundant and can be cleanly removed.
- While checking separator bounds (matching fs/ntfs3's index_hdr_check()),
  I also noticed ntfs_index_entry_inconsistent() compared key and
  view-index data bounds against the full ie->length without reserving the
  trailing sizeof(s64) VCN when INDEX_ENTRY_NODE is set.  Without that, a
  separator entry's key or data could still overlap its trailing VCN, and
  ntfs_ie_dup_novcn() in ntfs_ih_takeout() could shrink the entry by 8
  bytes below its key/data length.  v3 reserves sizeof(s64) there as well.

I have posted [PATCH v3] with these changes.

Thanks,
Ruofan
