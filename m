Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877967;
	b=hal4MPNNhfgnvPYp6Evu7ubvpyCSLV4d7xLZ5TQ/cLAM/icA9UPySdROrtAvLFwAxJVO
	 JMRL7uVLHhM+Ci79o8eXMRCHUHKYhikuxhvfJn4s2+zMsWBExOkanVoCm5wn7HLebcL2i
	 FmbyuCWRY18zEn1zjRByZx/EJriIly0Fr1u+45wB82S3Lh8ZRBnx2BFzQXkre4MPsMWtB
	 2A1G+cg0B0q0qXhNWWc8XxKG/0j7rip9YQjYSN6n2FWDSep42qfDwvoSEYJFl04ByROeO
	 AMrh5sIoG0su1UjqcB2x9Fu/1HmXCFIClQHNVnJ3PciGUFdg5QgIy96JMuyJETYZ+kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
	b=elHB8IPnLqT0bZ/Tx0cflpWgJnTP7jmJGce6Uj3HJxuV01BPUu7yLNWzvJdGL9NBOuIs
	 /CHZDcqnedAXkS+7K855AHJXIw5lJAcB2jbwuOQyMkHt/RA4RY6SCEIO7sMDvLOAbvPmD
	 tZ7cOOYm8g4LDYrd20x2wTx5gru5xCkgk+rC6h2Un8IOOqORI83eAiV6KFUGbsbJoHgiJ
	 smH+k0MW2+Bt9nihT2RlfzXG4iCqVtxUgD+WbXGrwWTLxvvF0LG95Ni91USNGLSi4xsOb
	 f/vPCdheGlHU1InJeFxD05V445FnJSNhe+2syJM9bXCb95CrtaeROY+mxTJc5ewfgZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089C0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2339066a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:46:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796877965; cv=none;
        d=google.com; s=arc-20260327;
        b=aaucJe2YTge2eLw1My8IZL5v2sEtLwAHWPjR5fw8qASKJW2e3K9Cldo2MkLN4O0Pt+
         iVW8ernMb24Xw1nWwSQG68pGdQ1vKBSN+hCtMzTnwAOeyWQ890dlPS4X63H8PRHpyykx
         nuchWxVMRYFWep5K0zXEeGNW2kpJVWAGNNQc8xBorfdTEriOwXrIWmUVbXCPakZ2WLbK
         izDfuOJGZRnD9s9wwRBtUibUfgQ16QQ+Bydmfa/HAeMks32gOg4n23gPO+gJ33i6VKO8
         brfE6dy//dOP+EH5vp2alvT05ldLZCvcEiwFIOb3syUZ9ziq6R5b1z9PPc1FuUCFaLtE
         KAUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        fh=ZqVcyJlXu5nuNxSezZoIhnna0hE8CVFvHvOEpA3I+K8=;
        b=c2+aNW8RwsoMxqdBcQRIkEwzLlytBkeD/m5l3zKHx8SBVE5onzS0mZ58cMI59QGYPg
         OfFBWEafHssjODe5swPOwChNaenv+cg3PCZedcjBZmN5JVsNQKKTiGeeO4KQmhqIQ8MX
         hUdxf4az7CHF5iziX80aujdHm5UHTLmpJUnTGqaCUyotUfSz/ILNSa6IoQSxfz9VSZfA
         rbRXFqxSwdl3nFFSEXnwk1+naL+FfSO1+mFiA+HVyBTMaOtV9zRME8Ms08Ald8xtwLi8
         d5SPcf3H2ucaUXMxky89Hk7K/lEIou5nLY8J/r9rd46Y+e8ZrnpP5HXMjOZuwf37Ks6h
         q0qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877965; x=1797482765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=RVn+f9DHzdZK7T/krl9WImSJRDHokGVlLwTMND7HRR8MWzgx2OvE8u3z0KfzuGkKFL
         6poH3E8JE4kzJ338sK8QZW7hhSE9hLUDAk5SZTuhaZoXS3OktQSExFV1vR04EPdf0WqU
         VYo72QXEhWRkbJpQe4kqiy8yFxPZUzJURH4jsQqzuxtyT357S6YuantuJ8YeVNmS0hy6
         poJHF7lsPDXQNWJkQFPctiWbZONT03/eeIwpB7bHbNOxkUkAulK8OAnBRzJb5+LB6pqx
         Dj1n9SE6SVS4Zcm3sGxREQqT0Z4miMcyT29d23BmYp3mb1Jza2XdF4RHgrw1uyccMVJw
         twpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877965; x=1797482765;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=W5e48d04JVdjswJgNCVfewD5EAhYY0dtASi7hF9vzabZHAUWEHGNk4nrIkOs71ACuK
         GjYVy1V9owjd+sgKbds6IDdv50aBVjWV8OgHUsjLILnJUmB21nVh2XFIc7vdFkc3BXq3
         gg0ST2WwwSs4lfeGwwpgnS2jt8GaptQut6gpKkwNrwqGGETv8CXHHz436LOPHcfNDsqa
         0x4V+HlBKdXFCaEyWT/DyoW+1/lkjUSF+MDRtwT9me42wxXzmthWvHZW2ZmCriUHKlWc
         tpS1V76VcaLfbckTcrtf6i3ByL2w+NiIJecykhznnAiqqdo9h2+asKc24rzwhoBG05aT
         G66Q==
X-Forwarded-Encrypted: i=1; AL+hErGOpzw/ecg1oAWxGXG/UH2LlZLKKBnlJcirCW2qPXkSwM2/Qf1mRhM7u91FuICP4qOPDrGNyllICu/GrE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV4vej3Ez6f5cSAiTr3Sg0En3PpZH8hqg/myMzwkAZsAAEnLP5
	3KtT3kroNGQE4lsNBBQrhZrTTZ9EfLZ1VQXcSHPXuGmN51pkwlRDarTf4V14pefscqrBl7SlcKY
	oARmNDqJRR2TYKtdVTvCg7C2Z6ac9ZrXz71br
X-Gm-Gg: AZFdTZfInJIWMiBtCsssg4KFSkF4rKvTdqkgxEwmgMBD9yoYlUTlPF1FYq5V+6FAK8x
	Xs61YYjpljV5I9NGaqkvn8/HH/p1eZlCoO7CxmtK+key8ISt8xKyYU+dtfmG5MJ4pUELUP7R+p/
	bxSztC4ed/NTJiwciYsmRGprRsMhoFWpxet+BasmSbeFNs31nqwKCEl1ImaIbaaIkyiVcZCwG4V
	4hRMFpS0DOH+zWNvZrtGR++kxIW2cnsx/g4rWtRS93zWaYaZV/akCzMSxVkHPMQKUli0dJ0czgI
	VgmYyBUqeWGqFslutWPo5Q4lmFoyRf5KadafFhJQb15kMJ0E11EY5vZpaKsNBhNPL8nMKF4zhC3
	l6m4KUSQZDnXNIJyytYXfmnXpd8PZ7iRccv4=
X-Received: by 2002:a05:6402:548b:b0:6b9:c43d:893 with SMTP id
 4fb4d7f45d1cf-6be65fa10aemr2799690a12.35.1796877965191; Wed, 09 Dec 2026
 20:46:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com> <20261209195920.2815958-1-amarkuze@redhat.com>
In-Reply-To: <20261209195920.2815958-1-amarkuze@redhat.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Thu, 10 Dec 2026 11:45:53 +0700
X-Gm-Features: Aa3M54pBliY-yba7LNqzWHXIPRxdLSjSqnlcvVdp4LTxnu6X3Dhy7UqASrZbWZU
Message-ID: <CABjBT5UKgGJYnpE_6cXkVx2XMqrXH43zGO3bhA8C=Zwajq6C7A@mail.gmail.com>
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 19:59:20 +0000, Alex Markuze wrote:
> Please zero-initialize the whole struct ceph_nfs_snapfh after the length
> check in ceph_encode_snapfh(), then populate the fields that apply.

Done in v2. It clears the whole handle with memset() after the length
check and only sets the fields that apply.

> That still encodes zero in the no-parent case, so please account for
> the NFSv4 upgrade behavior in v2.

The NFSv4 change is described in the v2 changelog. I tested the patch
with nfsd exporting CephFS.

I kept parent_ino at 0 when there is no parent. NFSv4 LOOKUP used to
return the inode number there, but the other callers have always got
0. An NFSv4 client already sees both values today because READDIR on
.snap returns 0 for a snapshot's top directory. With the patch the
handle changes once at the update and then stays the same.

v2: https://lore.kernel.org/all/20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com/

Thanks,
Anh
