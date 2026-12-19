Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662357;
	b=YZWk4JF8bo0O/B0jbE9NAypMd0E0X1IikD/HmoNgEoE7/dJerRhrOj68q3THxoFRKd9B
	 Y3vSLL3kvtLo6KMih5pgpG2MPITArddegrwHXr3DKBMztg/3kpB/P/R60RGpx6/8lhDk2
	 5t8BYZGyuwXqDx4m53URRqPZxpNpVNM/x/5TBerGDxEvO16/OJid6WQih7jsfelLqEWh0
	 PQmY8T5cC65/ftm94Dk6USvIhDpxFBpsVcYg1xa2fgX1af82sWafH6wLPlzNPlLmo02hg
	 DGQBBYTlvqfbtFnz9XVM3TDW67zoW5Dc9nWcTifIbpkVWE2aKk9HlqlSIpDVO/eMlfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
	b=ilg5W1bhEpDFeb5YZmqVhUF2X3FJbap1+J+t2Ayz0EWJAF4quSe1Xco8nQyViPPLKqju
	 C0jCD0LgbLww5jRwg8NJbyNWq6SRDt2gN8sO3A7APipq73bdMk/QacewJNhLMLixamFd9
	 Q2UtdPT95i4B+LgfHHrDcIBhPHBuR9RCbO3TP/qnPViFlhu3TDzbbWZddIxyI03hu695P
	 EP6XT9CyPHZS85NHvFUq7Hv/O5ugMNeZUiEWJmtGjpxFhLxXQtNUmigF5CSGxDmgTXAn0
	 vUbGKsrLRPQXWwAkTrcF5pcRegFjEKWIz35H8Un/gVeuoTwKQDXZPdXLVIOCoTJ8UGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="m3IiV/Fh";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EC8606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EC8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m3IiV/Fh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso1404115e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=m3IiV/Fh8CCb1B45yw6P7m/B7Osn3GKB3ESf2oNBsUNrJydzu9bYmnHchMrokz1EBv
         PMsupI43LFML9uhtDnspUz3RJS2AMZRAcC1r8Ynr9nINeyO0SXqfReEJSe4c2oxaTG7q
         VhhKBRKc7R23FG/CQF++OrG2SjvSnv58PJ9TjfrzKhiDb6HxpOX3NWPygjq9jOdfm7zO
         9HP9btTD/Ndxje85wwvYjRFFP46t9gV2y7UGfU7cu82/15kYuoLwReCVAYiJRgusLP9x
         q7g3OuOlE9JFFgZPXlYtqHkFcmevNF128oCAl2Bn1c6DEesS9axmmkUNsL8gP7IVFGh1
         QDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=YPjtKNyykapCuvcXQ8/i97LsbSee/S3a1Haa2+DdADSfVCEVyHWIvjLgwvfk8S2FFI
         u+TZtsqZlllEyMpnSHXBYddA4IGqtOq1eUkZPCOs6raW2/1dgvcBJWZDjL5ewZ2D/2at
         Ff6VaFIXdupzHiv/ypPXgcw2g5VQbVeHvLVJ8+MUyOgkGOXia1nfxpZChW2J/qrLR+4X
         SFFEGEr8ESG6u9bh94wiiJcjdBg7reQ8O5puzGS9A5hs02wUR4woXzl8lqjlB5l5muDE
         het629nSRKcTg2NSEZvgir0amtnBb3fMJl5Vkd3eIY3EYHkcE1lVLAjgo9ydlQwuPdLz
         OwSQ==
X-Forwarded-Encrypted: i=1; AL+hErE2/C3VEMbWxxCumlBCJLVKc5bIbA9+IUE/5QS1lXODEZhF70pcj9lLLHqVQpwn3rm5CQNomETlR+fY2jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0nwmfdj6Dxmm61lfvp9EyIrh43cNLtA4zMqqjvQPecBd9aimq
	DL9fGIeW+GtVBvvVQONAJShttzwSVKf6aSQHfqqWEo0mnx8cBq5Ib5L8/eUpiyskzxo=
X-Gm-Gg: AZFdTZfDsSjFN7ODXRQpX5efrxivl5THSiGqAV4kEi0+8xBWb2P5uWTFXJwq7L2ewk1
	rIv8GwG0SjWli5tXY7Yudj7rM+WjaX+M/HNjMooFmGA+NRZhYw6Imne8tNzZyrPV+DCmNeOlQiv
	wTbkdJqvqljlw5+G6JoH1EpDYr3NaeEErTfqng/7791w/0nWqb4ie0mfL4m0C7egHvdsQ2dRpGf
	bTPYKskOOT6ZGM7uvUyZdfHLxs9IFGUG2MKIuiiQQ7xrHRs0khDGgH2eG2OpFjSBXYJVNpBk6NL
	JoGSZ4DrZ1GsUQ1vU+WqDgPcHyYa0aY4a9/DSJxU6DwhsTDzZDGvEH20GHl4nWKBkrfASa5Zvrz
	uHcnGMs9Zgz12WY1NX84PXqsSexvS0sFqIdbeTkwo8xrYD+liGY0OwrwGdwTicy5iVW468AazsA
	OC/mde5qFGBMYxoHm/M6/Dm55ZjD9GVBRA5M0K38Lfxen9PA25uAvHSh01E5SAxR2y1om8p9q4v
	OKp7pj/mTSbrBa5yXWZiat0LVayqcd4AWhY3LXWG3G/AXlAzFVklSlcMVEhPNm4Smkoq00cdooI
	AUZdd7PQJqoJGHMIoSdUJcBHvEA7HebiWJCUJEMVzkFZjS9t0YowwoaXypFkS53cjEH9WuKLXPs
	23nhcwewCDpXhfApz+f/flshFNwtOKYHGDKFQtEN01ckCgFaXSzVgzF9HjnK5+ArV8eXBQ1Hn99
	OhEj/1ri3AySLx4jKjIalVhSqtKJ0G9Q==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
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
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Chao

On Fri, Dec 18, 2026 at 12:05:34PM +0000, Chao Yu wrote:

 > In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
 > still 0, so jumping to out_req returns 0 without calling finish_open() or
 > finish_no_open().  This triggers the VFS warning
 > "->atomic_open() left file->f_path.dentry unset!" and returns -EIO 
instead
 > of -EPERM.

Reproduced on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN) with
a vstart cluster.  The child of an encrypted directory got a different
ceph.fscrypt.auth through libcephfs (another master key identifier, an
empty one, a 1-byte one, or an unknown cfa_version), then an uncached
open() from the kernel client.  The same happens with -ENOMEM injected
(failslab) into fscrypt_get_encryption_info() of the child.

Without the patch, every one of these gives:

   ceph: [...]: Inconsistent encryption context (parent ... child ...)
   ceph: ->atomic_open() left file->f_path.dentry unset!
   WARNING: fs/namei.c:4399 at atomic_open+0x32c/0x510

and open() fails with EIO.  The fscrypt.auth cases fail like this for
both a regular file and a directory.

With the patch, open() fails with EPERM and there is no WARNING. There
was no KASAN report in any run.
.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

