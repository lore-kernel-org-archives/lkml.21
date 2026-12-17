Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467870;
	b=4awFnJBvb1U6dbNp8JEKFSqv+iwya9NY8rEA8/RvO7pktlw0YgB7guRznjqNxtKKVZGF
	 9e4ESQoyBmXNelIgg12CrvRUQp8BTCR6PXm1ludB8RJ8zWpFsWZ86OuoTXQluX67cAvUC
	 63lbLnAg4JR3gLzGKtn93tjg2WOP48ptCp2Fl81dkrIWVOMLF6Qt45yeac9pMvj/uNvtX
	 dJ6Pcs2HHEyFYk8/8teb5WLKuOJncRmevSJiw4vCnPcNkkZV/IK7cpMIGQKu9GO+uWzFj
	 DHTfE6vHmmM2Z5e4ReynJA1kvQDZY2jrwp0ERdRPUtmuwlbaMzLi96Q+ehkoSbdmXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
	b=N3i5/0O9pih+YQfIppiIxdoOXiXxTH1IHnJBsCFG4MH3VvW50f3LFlJvYZ0PpZWFueYX
	 Z9rKhB1bnIG9w0xQDYVTbIV19ckflrvHn403iWZub8c8NJpAVsIgANWpKK08auLkIXAOh
	 dUt7BzucIgUm9NWgDLwIZoptQzjy7vdMyI+xh6ytMTBaGdpNl9BY0xJs1qD4yCU6my9I0
	 8UUi93TBS1FdHxh+EUKDiBzbQ0C/0t9uKJsuKzTaKkJv1rkE3eiESF6vSSR5/r/ARjYO+
	 iqvLE7qpkV8K+o4SsQS5ZjHW2RqrzTxjuftnEeWmiAlZsn3u8zGlljsO3/Dp55qWdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AZ4K4wMO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B79606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AZ4K4wMO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so2030465e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797467868; x=1798072668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
        b=AZ4K4wMOeXi1EwmVTfio9DhVorQOTs+sRMo5IrVTYolpGC9beA6kik+1VKnCoFBisg
         FqOxngY6xnJ8/EdS09VNZ1Rd/Tep29FUME/t9SS/vjA2gD25tA4BScJlQciaDxF9/W+W
         HgnoGRAujMCafZ2AC/Pl4pm6wWyXmJ8EK2s9/p4oZd3aZCKhVuT3xeA1hXl7jNkJ47Gp
         kc1O/mJrLNTN64janyhda8JR/z0/WSpcSN95JJDi/vFGXLi7xY3u0wM59Uk8//SinCDv
         ApxdrudxnlsxsscGapJ2Z8Upp+r4DUl10lR5qZzgD+zG6OTIk/YfibwJIcWPxnNl0Rx+
         +/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467868; x=1798072668;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71+RU2YAAtyqi7rnOx+U0N0gUOg+FZ/B494RYk5bbnI=;
        b=pBNrEsRsfXnqwLRghDUPIlxNISUmlZbyX+Xkaz3BzLAVGgN57mP1Nv1aDuJqRZJvUA
         XkUoepeyxJuK1ca3nHFMcwhfeL7IFkL/g9YX3G0QMUy2/jw6ocXYUv+6q7ZNBuccY27D
         CzIcNNLMx6q94WdWAwjz7uVDfPp20JJGbbe2bNd5iaqJDFPd3/XWJ7yeAcVUvgPLoifr
         RecYqmYyv54DV+/TXCkt7p2NKodFWJ9Y20wqZ+KRk/qVKKVcVnW/pIZ1pwycD9mXhwR1
         zV6yk/XKqagdScqyOautgq5QeKfcl0g386XNayrGUUYttA+fauhAEdKUFLf7kJtzeDT7
         kQrg==
X-Forwarded-Encrypted: i=1; AL+hErGOXyLYydH5aZsa41nlm27KCP/5bB0uMJ6Ab2dB39Uf4yC/9GOluMTM3huJ4Q5X3PXQpKvAtTcvEYmGqfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2UWiZH/CxqJiD+zUU88tOQXci5Lw8Td9T6YTVQMPB1JtQ40YQ
	s7eWvihiaCq61l/Rhss0rKo6sOoRy8wUOx52p6xQMCZFs6P72LtG6bBpihZLI3szrT0=
X-Gm-Gg: AZFdTZc2AN+LVxCazlBJjAfFDekr+JtylhgG0agFmuybi5ryiP1HIJiMTv1ouV6w8NJ
	UCrelyIWc72q9c/Otaygf8shhp3/MlvarO9GwE2wfR3ScsFXPKbFL4J+svk2SCvZD2dJkKXiEA1
	EXcDB0Naz+HRFjyJ4y0+2NCsDlbxBayO6c9r0+6Serj8BBZdYv4jamMIc+QImhTLnPwQKrjEpFN
	poY2+JfaBwuH9QAFul2dfmS00hybWD7A9jvfcKreFBhrD9h6OHdnn/uz1KrX36BGK+Ff215xZ6r
	VQ+zb/z03BxRq+AuAYkx/ymgXfy1kiGUMadnp9O1495EqdQIL/rz1xCh30aFdafSAsXkgPjFyaH
	czNYRzs36nEaKLdoCesrNgumugNwDXhFAA5rCf2F8LRlnDQPJRfttEyTFcoGoO5EzqGHAXiLNwg
	YQmSXky6mr/v21ozBg9hs2xff6KWWrckPCP7sTM0CQURVjrMe56Fy+n4204puasdQteL0UDJ6/b
	3/KxaMbbNX6NErnbmytDm5/8mf5Dt6yt0cnXCXiHLg943Gdsx3Rj/EJAj6MrCDJ++P92RExMORl
	qG0QlQBNNz2nShTIiOq2sIKRSZEPXZL2ETXWNObz4CIWsnQJp6UuZWiT15p9rr5OX5UPA1QRb41
	dRio6RTWfoUI89TQeaTlBjvEO91RxDhRgW0mUTuXoc/UUvX959kgkm+v92hgWLfv/01dwFhJ9MM
	p4xNSZAWc=
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd9e0c02f9mr3397075e9.24.1797467868047;
        Wed, 16 Dec 2026 16:37:48 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm58307435ad.64.2026.12.16.16.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:37:47 -0800 (PST)
Message-ID: <12365d1c-8ae7-4ad0-8853-84711abefe32@clyso.com>
Date: Thu, 17 Dec 2026 01:37:43 +0100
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
Subject: Re: [PATCH v3 0/3] ceph: don't let a mapped write overwrite other
 clients' writes
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
 <20261215132455.3651188-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215132455.3651188-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks a lot for the careful review.  I reproduced all of these on v3
with injected delays/failures and a test module that pins the page and
stores into it:

- i_size: a pwrite() extending EOF into the last kept folio during a
   head writeback lost its tail on the OSD, though fsync() returned 0.
- Pinned folio: the WRITE sent live pages, so an intermediate store
   through the pin ended up on the OSD.
- Redirty before folio_end_writeback(): a second fsync() skipped the
   folio and returned 0 without the store on the OSD.
- Snapshot: the write fault spun in ceph_find_incompatible() with the
   folio locked, and the unpin hung on that lock.
- Op 0 of CMPEXT+WRITE: on v3's base a failed message allocation freed
   a stale SPARSE_READ op (double kfree); testing zeroes r_ops now.

v4, rebased on testing and following shortly, fixes them as you
suggested: the length comes from the size read under the folio lock; a
pinned folio is compared, sent and taken into the copy from one image;
a folio under writeback is waited for and rechecked, not skipped; a
pinned folio whose older-context data is out moves to the current snap
context, and ceph_find_incompatible() waits with the folio unlocked;
the allocation hint and write metrics are added to the kept requests.

Going over the kept path again found more of the same kind, all fixed
in v4 and listed in its changelog, e.g. write() bytes that could look
unchanged and were never sent, unsent runs dropped when another diff
request failed, a retry redirty missed by fsync() and direct I/O, and
evict() waiting for its own writeback.

The tests for all of these pass on KASAN and release kernels, as do
the earlier tests and fsx.


Thanks,
Xiubo
