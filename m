Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880675;
	b=Kz+DuKvcjTUFm/EphhtFBc+D2QUnw70Dsafrl142FlYBU2hY4ig9A0Hj8zZWb+0KFWiD
	 3X3PdBabI8BFxtHE9rbdvdCaJANfUbvxug9XhJcs0fOMANXacutnVZk6dWA/h6g+7e+Xk
	 V4w/vR+8GwsKQyv7IH5wMcEY0GUTEdWiAFoyrGZOXCzCJWN4BGtsYI/FVqsihMR8uCdPr
	 1Tct+PwmkxwuQdVCMX4JdcaYnwBw+y4A65xMsZu0PJZZJ/qGZfM5uQon/Nd2Pvl2nRZkz
	 XQsjETIwX9ojm6y0EXM1On5mtDc4kH8IctzolVpRsm6CayvBHIOrJNZfrbHpeBW/SrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
	b=hbFzhssQHBY8AmonVhyUEjY5TaVb9tDQ35/MwaSNiuy6UKoIUufoUab/kBKlx0wuv4Lj
	 6Vs/AkpJUngwnLkxN/8bGI3zCfvmbpTH+dBawd+cZ8EgpJ5kd/Co0VsmgtUwWnilsIljv
	 isuzmrxHDIf1lUeTbzmfnUGu7UzKvK80TBETFQCv+vBL55qCUiDZL93vrXlFNx3HDX6am
	 fnsLOpCdajPcfAP8J3EQzYCzOOH+87hCIeotPxuZwXP2wY7KXBy3CNCt5NNVKI7fiWOkT
	 VT0GZQXyHyzejOd4bRYIe8LHk7OOjHcJwD3X4rsOTK/sKqHQZECM3I0liPq6A6A4MAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=L6EX3co9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E880606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E880606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=L6EX3co9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3795462f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798880672; x=1799485472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
        b=L6EX3co9M0AVIrYSk1FmHPzrCXyVHYuFxXCIIdh5UqL9Cp6AIhBd7C3cORDwX8kb7x
         NF7uAeuncT6Vmap4AcRPtARhBhrIp8sFqa2Tro9+yjRLJPAd2PQxevGpr/PaKbmLyOv+
         AR3cp3JMVLdyEzl6eyJ/ZrewqJjs0dFq8PU4YB+5SNfMYuCUClzbk3XAqhDWSKsSgzHV
         DEOJrfXtSxQBwzleK2Ru/cQcS2RGap2Z3cuFcKpG+pgHNfilP2B8BBixIU9p03DogKdl
         K58rFBy/0JDFWOyhT7DOiS9RBEGt+9iEjVVsuU43j1/RF0qW2Fo3gxtIC5a3nXCoAYb7
         OlRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880672; x=1799485472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
        b=zEtva/XeA7Dd+g0M8cww49zA0eduDgvy2ViYSBb6CJ+jnpGhj/G5CLk7UGurq9KpCJ
         qI+pFfOWMNjGQxHkfad09gUPCszTONLXUPYOc9znHOMs+6Vnuwbcqdrkd/huoJr0qQ0H
         kpALFCsvokRJcrrbrXi9WugliRzpj9dYXuS5YK8RyURQLS2CrCeI2YWiUMKKnOJWe38F
         UsxX7gdbrSf7PvHUAGIEqQ1l0Uve6q/UDIm5bD4KeLUNndoNTcvLBGDwpBwGEpsH9Wuh
         2se51eA/PXAVjFQ5wPTRxcfIiwmW4JwD9iFeoFISBP4Nre/mZrrwBNXpuYecQl4t5K8K
         OIHQ==
X-Forwarded-Encrypted: i=1; AL+hErHGqW8731VBNG21jGHe5U7M+VCJfUVZUX6SiZFGqQdyn6s8qcJkZ7S0v3NP6QS4+DZGp2ySy1bVG1wx3aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRKLoeOqp08T+xD4FRwpNd9gOhoQYaVyUsdjAQy9tTldLHvyAq
	ptg/uarKlQ1cJunc9exMPvnRK/4yckckQxf9BCqrCZ7tike7WMWsYMQrQxBIvDbz99c=
X-Gm-Gg: AZFdTZdHq9pvEnUSZebwrw+r+vrurNFPugjFDetvoVyHztMzlIoTHUGkGyGTbfekXq/
	vCDBkLGeiqzLnX+V1NE+eIkub6GeWA6/o6Y8bONMbk/Vfix6YcXckTTxn1AnwvaBNHrdOXyNOvK
	gZglhBMDhIKkzfrACzoNm+lGhj63NM8USoIy/9cqjrzgu4LazuJta8blPshqaxV53VbN9FTnNqD
	S2Cmb9vmJ0P4oKqy1B4UI0Wbj9GSESkN8A/jGcRdW/jvT9hW+VUYLhEq2u4md/SNPAkpbXc31c1
	NN1D8m5JUarOMYy5Mt/C2vn96Ly8qsqisSf6eACCpzHlPqUegIFa4Ki3Lj+tVwyohejj0sJVZTh
	C4O40WJpRT7WSh5EAke96KLlf4miJlLxYo21NGrvp4s+F8o116oWbs9XLeiwN2kYXFw/6BaCcLd
	YTtELz8ABGIU9LyogbVkrtUChJF+zO5G1f1+1uwdDt+Cchd2xbHvvhPePyDAXv4vQ+ZHU1Fntz7
	Q+AEHT0QO62Y9iwU93j2pL9w/0JkbU4vrU/lC4JGdSzXA2I1l/5M/r/DzOLu3i0CkZUixNHX4eo
	ng5PS25ksc+YeBdZJ3GpGonT+MdUyLnHwKIoYD/wn+ZHwjHlXMN3Ksks2rky5AOsAiM2eq9eQp3
	P9Ic12f5ZUZloRaey0ggY8QNj8Q==
X-Received: by 2002:a05:6000:18a3:b0:4f1:5b80:8264 with SMTP id ffacd0b85a97d-4f15b808429mr36721591f8f.27.1798880672326;
        Sat, 02 Jan 2027 01:04:32 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm84301827f8f.50.2027.01.02.01.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 01:04:31 -0800 (PST)
Message-ID: <a0b72fd8-2fed-4255-bf98-73e98dc8597a@clyso.com>
Date: Sat, 2 Jan 2027 10:04:23 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ceph: zero the holes that a partial write to an encrypted
 file reads
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
 <20270102082503.3931785-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270102082503.3931785-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for the review and the testing.  Both notes are right, I could
reproduce them on testing (bdf85c3de6e2) with Ceph main.

 > 1. Just above this hunk, when first && last, the second sparse-read op
 >    is initialized with the file offset last_pos and raw ci->i_truncate_size
 >    instead of object-relative values:
[...]
 >    (0/19 failures when combined with this patch).  I can send that as a
 >    separate follow-up patch if that works for you.

Yes, please send it, with

Fixes: 33a5f1709a44 ("ceph: add read/modify/write to ceph_sync_write")
Cc: stable@vger.kernel.org

It is worth its own patch: without either patch, a write over two blocks
that both have data already destroys the rest of the last block in every
object but the first.  Your change alone fixes that case, so the two
patches can go in independently.

I tested your two expressions, 20 tries each with a second client that has
the file open, and 20 with O_DIRECT.  Number of tries with wrong data, for
3000 bytes over two blocks that have data:

                                    my patch   and your change
   first object                          0           0
   second object, at 6M                 40           0
   third object, at 10M                 40           0
   stripe_unit=64K stripe_count=2,
     first object, at 128K              40           0
     second object, at 192K             40           0

So with a striped layout (inherited from a directory that is not encrypted)
it also happens in the first object.  That may be worth a line in the
commit message.

The truncate_size half is needed too.  I put the old content of an object
back after a truncate, so that the OSD had not seen the truncate yet, and
wrote over two blocks beyond that point.  With only the offset fixed, the
stale data came back in the last block, 8 of 8 tries in the second and in
the third object.  With both it is 0 of 8.

 > 2. Minor optional nit in ceph_fscrypt_rmw_block(): checking
 >    op->extent.sparse_ext[0].off != op->extent.offset ||
 >    op->extent.sparse_ext[0].len != CEPH_FSCRYPT_BLOCK_SIZE (rather than

Agreed, v2 will have it.  With an object that has only the last 100 bytes
of a block, v1 accepts the write and turns the block into garbage that
then reads without an error.  With your check the write fails with -EIO,
as a read of that block does.

Thanks,
Xiubo
