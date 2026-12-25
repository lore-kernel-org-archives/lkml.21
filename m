Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210344;
	b=hG1ZPRzi+uABnU/JgOKrdE9ZpDB1TF88+8TNzK+Yt04qaSzkqLL1IPkuApJHPPAi1wOB
	 0gj0tuGKzJSDe+T15FkcujgjAY+6DcbzFxG6QqYbmzKOc1yaEcjktOnerrqy8e48jYT8W
	 w8L4k0r1O1DlvH3uyUMALgjWdtWLfas0jK3psqCygzLYVHbXXs1JDTT7gvlzbyEMd98m4
	 BIy3DttJoNkx9FhbebgDckXoGUrBfsooz1WgicX3Rzn5hdQu6ydQGseFSzoUEmrE7VloT
	 EQja52W3TwhwT/Q78zykYoIfGQCvGSxt5enQ8LD5GJ2JlEeDFHypkaCKSWqKgGebB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
	b=Yd8QeOUONcGtQq7OgTDIFDEopbRscnacMqpPQ/KEqvPLtMhRTbI8VT/C2ugVO2AVsHBU
	 uXnwUzCVjkttaWysql6U2WwF/faiELrOVS9N7DFKT6Uch3t/w7buUkbCg5fZeSctkkIIw
	 u1GMfeOheZ2FpX4+UGBPZqj2iwSzhxrhNKW3ZcSI0Kq0VnuBlTZsYjePQC083t4VCtTBn
	 edRAmytix2YVzOcjfTWNY+iDHVtZln2u2e4Bao1sN8nIBAONAT0yVEkkOXymHAJsHHvaa
	 u9L+nuZkoimi9SXux3K2rcFY45Q01J13irB6umFjn3f9Tvv82W97zW8aFCizdlSAZ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E488D606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E488D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1655697a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210343; x=1798815143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=QUqrZ9QIOERfCQKCPhc3kMSl7DyvuScD/0F7W8rFek9fXVKDJ1VrQ5ZkJnIOnlnk3t
         avFqm1oeMkkcJWat8n08AEOb3uVGnM3Y6DrsJmcO8HX5aw8fk+OjUyzqb0/TxRLx8ENN
         XswL1KozCBDGoynGmcQETq4R6TYk3Hr4cHqJaADmGxx1yZKiVrQP7L4GqoDUjGFJiEwb
         FkssjoC8SmhHHHGg8DTbGNgqagUGUMzEoTPjLZqB15z0Z+CpESQXH5Kj2vpDQ79d5/AB
         Q3op3bnm54ws/iIBBTibRMEP47IzFQiykzWeu4xLRm3ULNyTR+fxcGqb7NrGdU3Hn5LA
         pZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210343; x=1798815143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=tCtXHsfEWblR43jf9v9s3+RlwbfV27b7wQpKEvTizdeChPU6qoY525VcKA5EWNc4F/
         eNhL+BdcC6Hyn/3l1gt7hAikXs9r/xh5ab8LUA4UsuUaysOFFiopZob06TN7DjLMBjzZ
         ly4XORFVoVoNFzumtrXgKzI/m6a0pc4D2ch1dYXGznr39rQBCctyHSvpNnN/E6TYp2lK
         ESK3LmnvvSsvEG17n9vL/P9xekntci5xSHRQC4uf47OFIgI5uQyL0raO2+PWOGsSmnda
         ak56pY/XJWB7Lnz3AGJwYSSv4Wu7z1LQAlCPxbW091IeiueMc+Abvo6CcvfFE2V1vkLs
         IAxA==
X-Forwarded-Encrypted: i=1; AL+hErEXIwrmX8sJY54/jNG8Moz8K7mnlWoLgBJ8zMfFHbVkdu20RmhD83Yy3S8LOpdCeesbjaDp0VRBkeMLk9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcR//MWraA4Oy90SeGJssSFuLO4GLdptSF3IxLNfTLzTtjGOD/
	C8Ipr9YjUGS6r9h1VeDKTITwzzzP8M8uOAt7uZKpRSTXJ3OLX9+7sDAY
X-Gm-Gg: AZFdTZchAuNxAgTqTfMrEPmcfsuHJEi2AW5TzFJcwNOHEIrGboevo64tTWAheg7xEJl
	Uqn5Ba+iOr4RMesyQi6VnojtwB+vKr9SXe9K0ylqAtL/a+KiiFm7W0omRDDkff4v2OkXMPPnDpO
	dkub5+2JqxCsUvw0VUBj7OdbKQBFPfUVTGcpNgVHfb2fGIv/YFpTa29I+k5DveKtz0VGqgeReW+
	mTW65V03Xv1iXL3iCdZ/6yxiLOclsuYB44tYxKZ2GleyAeGATNNfGjbCyiOOrf1ZsGglE9YkMM5
	DdauEpuWXyVwfIBcHUDXb3pYqhFruQcn0JxEwyOqaaNmOhxQzdWOv1EZ2IlOw0ToCaZJyeTnOBb
	cq83l34RlpxQFiFxmlkQERoajytIeFGiOBAvFV1fQEdZzWI0Z9RXkBs6ysnNwTIoZ7+85HSzlCI
	GC35cu0AghJHhuteqyMeExP0Dhe7Kybri+x60GiMtXgCA9tu0fICM45riQ8y52DIGG49EdQ35Yh
	uJ5F92B3k6e3PXJKD46Pn0q5VWrimkWAGjaQIDl3Z4vrpBNd3rZ09ggHlLoQDlYySdVCjwZ6xPa
	OIunEQJi5vGtvOIdi2mg2MP0YfYoQYWBH8zO7AG+AKQSGBoUxDBWCA==
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9454060a91.66.1798210343117;
        Fri, 25 Dec 2026 06:52:23 -0800 (PST)
Received: from [192.168.0.4] ([115.69.119.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm6585484a91.3.2026.12.25.06.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 06:52:22 -0800 (PST)
Message-ID: <944e2de8-37f4-43ee-9e6a-42cf20cc0b8c@gmail.com>
Date: Fri, 25 Dec 2026 23:52:33 +0900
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
Subject: Re: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
To: Xiubo Li <xiubo.li@clyso.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
 <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Language: en-US
From: Junwoong Doh <jdoh.kernel@gmail.com>
In-Reply-To: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/24/2026 10:10 PM, Xiubo Li wrote:
> The same return has a second problem from 1ab36c9dfa01. It skips all
> the remaining inodes in the realm, not only the one that failed, so the
> snapshot gets their post-snapshot data. I wrote 'A' to six files and
> left them dirty, took a snapshot, then overwrote the files with 'B'.
> When the first allocation failed, all six files read 'B' in the
> snapshot.
> 
> Continuing the loop fixes both problems and restores the behaviour
> before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
> the same test):
> 
>             if (!capsnap) {
>                 pr_err_client(cl,
>                     "ENOMEM allocating ceph_cap_snap on %p\n",
>                     inode);
>                 spin_lock(&realm->inodes_with_caps_lock);
>                 continue;
>             }
> 
> Could you fix this at the same time in this patch.
> 
> 
> Thanks,
> - Xiubo

Hi Xiubo,

Thank you for testing the patch, and for catching the second problem.

I have sent a v2 that continues the loop as you suggested:
https://lore.kernel.org/ceph-devel/20261225144706.3042936-1-jdoh.kernel@gmail.com/

Best regards,
Junwoong
