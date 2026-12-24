Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117863;
	b=Xztu/m3Cnh8K0HF7RrxD9OCv+caBV99WHsVtZr4pP3j1O5I3YvtrqPO3Ny+N9lrRFNtr
	 rpPNMwTXY+Q9Jw2RRb3Qs0ufgbqvr+0uq5gkznV7MkKiXxZbY/uMSePo/pnwoWKpFTMSZ
	 arMtxeRcKB+0DjyOPwzce9xNcHRGGUETlgFr2ujnMQb2DoruviMqMXkP0KwweRkFCa8zY
	 X2yszJN59GhWqSqc3WWPvw1Jw4CUDi+VVj77WfPL4B87hlcszggR4hqLYNy6HT9f6mjOS
	 zDVPZoO3UIFDDlBIPZEgvFw0/NuoAxlexvIk24j1E89I9DWkhhqRykeXCAQsJgKb2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
	b=i9uLr+Th7GMFl7NlcGg+oxxV4YU+rf1TOfF9lsIGIQPUYUgWtgbma+Q3iL52eF8ItI/Z
	 EnJbqvD09c9VsyXFIVtXrWMbTUeuSbMxsddWtVXEYHztojsNJZ6Byz88QNhesec2pCA45
	 5CFcQJ+6uy13M4U0eoD6WP9CLoTPn5QA+9cOnjmCj8p5y0O5dCZQBFewEz0B/7N8pKGov
	 ww2v7YeoqRneEBkm1PTLoplWsdzs4fdxd7PvTwB2S6/+k5Wm1sXntCjUrryh4gBJmGlmz
	 hyefkfTtyvVxYljJXUWCaVRW/2D/G6XnX9IG94scDbtUYZj8HXbXiW/88CJPbqTh+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAE7606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Wr+dwuh4
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59f95a796eso275537566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117862; x=1798722662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=Wr+dwuh44ZXW1iyrbx4nA5jd4pHFY5AiAyyi4pg7mgfYwj31a2Ea9XOapSbtzAMdAP
         oWU8sAgeNhl+3PzONaOX9UvnkCZGNfZbr5hBc7b8nOdK+GLH05pUEbJOqjHDVQnyJsH/
         7u5NniRfYoLCVy1Z+HwrerM+au/HpUNz/RthQMvVUv1yF0SQKLygE72g900tLaKRy22h
         /yt+TZAnLadqzZzjDnmAQz+0W9M9gI3sbHmclgnmk8mdIU8zGZjvqT4cEhLbGCJLW54O
         7bOdl9QXU7WC4kN9W2t86Vzx9QZj6w+NZ8NQHdUkc4nUHcX23isBL1+90fcIsQp86T2N
         mlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117862; x=1798722662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rnq7ipvc31owtJAaaGuMgYfUU/49D1mtDZ/ge+FjSk=;
        b=UN/m6xn04PT3TtDd7ryvu58VTD90AalWX+HSR5YsUm0HQft0+P+wL0y32G3guDhLnw
         vXYJRd65LEBlgTx1I7g/w6oLTOUArKrPXyagIWTu1bEiSrvnZx2puGjGXIpzsTquysyK
         ufuinFTV5v6a701tMn0jretiBad3lWKWlRGqDH+6/2aqXjjUuJYAqNPuewjVnB7095pz
         b3Uhje7NQCDwUYuhu9OWj3gIVWFxkfmT9ZaexanMpa/RhrJJIq44KuwuJq1HvQ4fRoj+
         ADiXSPEWUMniXFvRelWj89vt7KMU9UwPCyMgeKLomfvpmv42jmSoBIgZnVhfSUH84qCf
         UFOQ==
X-Forwarded-Encrypted: i=1; AL+hErH02ULj3nTvdmVhkeOA7OTeg6TdSbpDQPqjWIlDO638MLvW15VeaRt+EPMn1ZKYXPKadqRYvbC3Mn8Nj78=@vger.kernel.org
X-Gm-Message-State: AB4q+uESWWWTjeKImrIVT78LWzmwX6Kf8tpsnSQ+i9HS0y1+wfW7KR38
	hRUHhO3LhvKasuw36XOvU+GMKqXLNVnjhU3oNNjPhotoox5oat0vQl/4b3uyXE/Viq8=
X-Gm-Gg: AZFdTZeCSg/+bzlJZJUpv9VsgGAb1geL8PdgV+hJeCCwd7calBInzzmnIO7fPEb3rYG
	NHohl0Z8uNXxEIumt/nVYSc2T7AphTpae+iWdHm+DtKpsojh0rv07hvsK8q+Klk63xhtFXEnc98
	WacWTyJgbjAZAEbX6BAamxnqUBy+rCm0jJaUvtcGm4zkHpfWRvjmWbjTILQpFDjntJRuJRy6MLR
	XKSju8p7xnWoYZx6DXpwxXXtabDborN7f10o0OkXekzxUtU8u1afc2IJxMlBfErIfIk8GfilX5b
	+kRSDMFk8YBAlyvYH47Kt5JpBqq8M6LOco6UWTlQ0mjutogH8Qcu08uM0FXf5RYWZIoCy/an+8s
	phFRMzQv7R6QA0rrHePUC8l1Xqfrs3vScg6oRgdf998at2K43Tbl761k2gH75OxxGHY0eyNgY00
	gCGeYKZDFP52d+pkkxFM6agx8DLSPgu0YH5xknPUKmbaMN4G6pF8f2zvbe2yP0iwu35sjFHlE+w
	M3HKa0SlUaa9hNVZpMHX7t5TuvJzybxv1gK3PGwudfkXMUqBVZU/RRxQKREoIehOhvZDGLkXfiB
	mQJF72nuUa8Gc0S59aGBZTEeBcQM+pdkRXA7Tx2TvFU2kXo5kB/3COyUHcjpSl7aN0vRsXYDaIv
	C2Q39vzJ4z8YhV52GLmqskVMQSTVtcgmY2ffeyOMyu/EXAqZ4Oz5JWj75N6sVYKtuh+mGiK00oP
	Euss1sZzxm5K97qBg+uZYEeAnNPSG4
X-Received: by 2002:a17:907:3f0a:b0:c56:79cf:1b13 with SMTP id a640c23a62f3a-c59ea801fcfmr585992966b.14.1798117861548;
        Thu, 24 Dec 2026 05:11:01 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm13141531b3a.0.2026.12.24.05.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:11:00 -0800 (PST)
Message-ID: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Date: Thu, 24 Dec 2026 14:10:53 +0100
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
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/26 7:27 AM, Junwoong Doh wrote:
> queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
> to each inode with igrab(). That reference is kept in lastinode and dropped
> only on the next iteration or after the loop. However, if the capsnap
> allocation fails, the function returns from inside the loop without
> dropping it, so the inode stays pinned and can never be evicted.
> 
> Fix this by adding iput(lastinode) to the early return path taken when the
> capsnap allocation fails.
> 
> Cc: stable@vger.kernel.org
> Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
> Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
> ---
>   fs/ceph/snap.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..177efb218075 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
>   				pr_err_client(cl,
>   					"ENOMEM allocating ceph_cap_snap on %p\n",
>   					inode);
> +				iput(lastinode);
>   				return;
>   			}
>   		}

Hi Junwoong,

The fix is correct. I tested it with an injected capsnap allocation
failure on a KASAN + lockdep kernel. Without the patch, umount reports
"Busy inodes after unmount" and then hits the BUG in
generic_shutdown_super(). With the patch, umount is clean, including the
case where this iput() drops the last reference.

The same return has a second problem from 1ab36c9dfa01. It skips all
the remaining inodes in the realm, not only the one that failed, so the
snapshot gets their post-snapshot data. I wrote 'A' to six files and
left them dirty, took a snapshot, then overwrote the files with 'B'.
When the first allocation failed, all six files read 'B' in the
snapshot.

Continuing the loop fixes both problems and restores the behaviour
before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
the same test):

			if (!capsnap) {
				pr_err_client(cl,
					"ENOMEM allocating ceph_cap_snap on %p\n",
					inode);
				spin_lock(&realm->inodes_with_caps_lock);
				continue;
			}

Could you fix this at the same time in this patch.


Thanks,
- Xiubo

