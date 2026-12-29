Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515449;
	b=v9bQjV3bdV58CNIagYyoOfl5L5b+HzXXh4uVBXCi/nhDpxhIQVJe3uXPe6lN70l+ieGd
	 X2TtojEJzbge7Pt1pJWXHp/gG/V5hAQ6B0CmiCKTSSgl3P2slAeBI8G9z7hQVk5d5ECPx
	 07++Mgdm3XtZCkMUKzaVcCumfOCBUSTlMjLsy6ZMF90zXhZBrxpD3SGaHZK1ooAOt8EAU
	 zA5tw6tWACFmu+EZJVJ9sA/zw7H/Fxyy5T8ZiqhrLhzgF/tKooeGjO1fnGbarXKogVmyy
	 S0pTk5S/SKT4NZ8Kwj5NzxtCP992c+THgcHarruU3HU4B9/UEgi1vd+W2WeRotLDjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
	b=H1jkVBdMGZKnD0YhtO6BzQ0aDCA4M86amfxnKMa7DOulKD0ckzTaylvOIy96uNJG1iGs
	 ai+UCczLxgpK+Qnm18k/QRfJnZJBAka5CreE/OMYbdJBgBN50zU2PmKLLReC45Le8XbSh
	 fXRnwe5XzijsWOUvb4+zzll5r8EXm5wq70xwFGZUqS6ZaotH/5s6HoWqSATJbxwvn56Ge
	 TLMrG0nZ0ykzjKOTaAfw2vVitlosas8MTxe9S02kE1+9hfngXKQV/xjrxTJpZxow+V4N6
	 n/ZjdykcmkgNq5lJV69CWwtYmjBTxSuZ9krI2+wrHk/uC86X3OwYWCR1sk+LhtyU0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Us/aBOIQ";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B695E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B695E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Us/aBOIQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51792305e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798515447; x=1799120247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=Us/aBOIQAVo1h6d01/uD4OjtchJDTdFBuAzzkc94GoAQzaZT40L5Tcpjktc0wJ8wMs
         pY7AMaE+5vYmMm2vbFeKUhYvMQX2CMbT/dhvUqJTmfSSrPcnX8CQZyBpuAu/iUr2HuQB
         FIkUh2VxYpjxBeFI2xMideU059jlVdkbRYnLXIH+ZSIXQd+JyoSGYPFeBsbkUw7C1Bbx
         LSh4yaGFshWE79ILmOIzZaeU24dqNtH/6S2WcauKwCq7qESpE51VOfkS16dAPNhAk083
         NAeqZnE1KguJQ5LaSH6rZsgu1O4ExTsTlOqYU6517mNc7KdzEE5STL20MnUFuqFBQrBM
         QNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515447; x=1799120247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHMFmxIkvHdiCjmG7GC5eJAFrwowDqzq6RcZR4A6YNs=;
        b=MkfKrt7To0ECzoDkHXXgUpE4o1lODwyGBx3THVnXb0mgqtD+viWbOdCD5gDRw2fU+p
         seEmmRlgIdRHgg9TeX83uI50G5UYAl+BWxR2s4xWrU3VXRfmbrCf/9TUyNfBNdoqNeYD
         OpsLL8FNOUaGXD0AJd6GkGJ/SarPs2gpkcu/rLKvhqV29BmaxyMWt8sNcKQvYHc/iTxZ
         ZS8pj9hH0JYL8S+PmxfmkOVZV+BUE4j1j4Mu900mZsuHSNdGT3IyvdiUk6ZdGt4A4W+d
         bUjvwduwDHrAeFgc7SVCUVaCMc7NCtXmSSzsnRorAQA8ZZSghKSrIQR8JpswNFIINhna
         ghKQ==
X-Forwarded-Encrypted: i=1; AL+hErFw4wvHmnWdhbajspnufAj94j2RQRDhuot5UP4l4g+UKwj+J8kX+zd6+fUXMgafkhzJP+9Rn65jGdgm+v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRvmx9jY+yCfeJsr1nvyHPnLkgEi4mDqHS6b9xGss/PAAiNSG4
	d+HUYq4gdhiH96JG6S5k1L6a7GkzboIiKdYp+hUCjXc6WRAxXndgFtNU9Bcx596stt0=
X-Gm-Gg: AZFdTZepCcvV6lZOIFfP0AUMGs+EnPePpFDIsg8AhPwJvIjD0bPX93mXDUYVybRYr7E
	utRXzj7adARDpOOxX9W5jW86G1/CwgLY/z1GI2yZIhWbt5OQn/zsroOtIvPb2daF57cJLe7jOgM
	N2k+R1o+paCTuDfxlpnLUdAD0WbbJ0DcrKJzcL4ibou8rYSwp9hTDH9bhsMcA+SLcxIxp+kzl3R
	rnn+g1PNtnpt0SSd1IQaMXSABB4M4OBEuVtBeG5VAMsI2ivaJ1DqMpf2pfla/OcaKF3+59llzpi
	p3CrNCY7lfwtOQv5OJQSdzH8MR3vmepwVVW6LmpylfovfB0AFSJ1lSwU2KUB5718WsTTppvRqsM
	Zd8FzqaPtwdkfaRdqox6K7JRvp36TeNHsxvOUJaMl7eosCjEWVk/djwhv7Xabp2zcCqVjgbPJdJ
	KrTr3B6CpHgfP0A+VnNp6inWO0RNb77Qzi+eQSNRa3KmiZQwFLzXwQHZjKOtMxPiun53KHWo0YJ
	PEMV7RQ+tnP4PrE2dpD/noNMij9y1Klbx7c+d3m1OF/vKCoxeabRT0zqqE6jc9gFdAOz2RQ47tq
	O1DMgdHGm7UgUxhvMPGbJW2M2QcQX79L8stwSm/7TXZox6WNMCYfShlZXYzyZzeQl+EEYDo3t+7
	O3Wlj8F85JE7DU+OzmuyeeWhkcaNQE9CiIzcOvNBRwuJ87L5NqIEOyaSEh9Rq0IC9WEIXmgEg8o
	6KRCqnB3NKbPCoCOhxkOLbuqhiRg==
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bdcf895613mr348944635e9.6.1798515446484;
        Mon, 28 Dec 2026 19:37:26 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm26006473a91.4.2026.12.28.19.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:37:25 -0800 (PST)
Message-ID: <725dfa82-f30b-49b6-8d70-ba368f8d1d8e@clyso.com>
Date: Tue, 29 Dec 2026 04:37:20 +0100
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
Subject: Re: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if
 capsnap alloc fails
To: Junwoong Doh <jdoh.kernel@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Dec 25, 2026 at 11:47:06PM +0900, Junwoong Doh wrote:
 > Fix it by retaking the spinlock and continuing the loop instead of
 > returning. The reference is then dropped on the next iteration or after the
 > loop as usual, and only the inode with allocation failure is skipped, as
 > before the commit.

Hi Junwoong,

This version looks good to me.

I tested it on top of the testing branch with a KASAN + lockdep kernel,
making the ceph_cap_snap allocations fail with failslab. The test leaves
six files dirty with 'A', takes a snapshot and then overwrites them
with 'B'.

With one failed allocation at the start of the list, all six files read
'B' in the snapshot without the patch, and umount then hits "Busy inodes
after unmount" and the BUG in generic_shutdown_super(). With the patch
only the inode whose allocation failed is affected and umount is clean.

It is also clean when the allocation fails in the middle of the list,
at its end, or for every inode, when the iput() in or after the loop
drops the last reference, and in a snapshot create/delete stress with
30% of the allocations failing.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
