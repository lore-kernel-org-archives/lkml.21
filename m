Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085634;
	b=v3OfnlINx3tK4oiaaWDFysHC2OQEvpjmWVaC9L58ryzlq5PmvWOJOMX/VAbiQSiceThk
	 1wZVq183mK3DV8M1c3dB9lokUZmLNorFaqhsSxEPN3qD6xFSwhp4mOXFPhSWyPR9chZto
	 7tjLwY3DLwiTyMyrKCFbXdukf1i98ev88XrDm/D+ApM2tQRoeytYPvhUMoC3NTllfQVtp
	 oYPkjLE5i13Bm4nHt54uDWeEsnV9qgcr6LAnZRcWj3VpHSArc41BecCzzeBtYvb9J/w47
	 h2hAfRwBGjyDU9NdntWrvdo1Ws8p7DmAM385lRr+o1dWdlDi9o0dQ3ngRwQPAmDHEsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
	b=hxAyuk2kDGd1DBPeAJPrH6r+XF/Zz/QX+qk/CUF4jt0kE50sHZ4nPBCExI618+6BXgRA
	 IIjZ7WWieXyDm6OyAqreKkevYoPD8jXKf5nXI9vsmYMRVj415+NHbeDQymvYxwjgdDmK9
	 z+xfjBNxtY6+Nwj8Fu8cISdH4spu1PdIguaascFv1iKNlpl/xl/TI4Szzil75tEX2sAO9
	 lPlSLjWcFmrVpN3HXDjdeU0wu/FI43rEpz5SwX9lv1xYitFUZvquQuGK3160pZG6w8o+7
	 yvYxGWUqWtSb0+VUbMHJSz+ikLuwSJPc7J1J1v4ufRHhgpM7deRVy1Z5Lhhg+GJx9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62B5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f761231c6cso156805ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798085633; x=1798690433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=k2QKPJv70yESfNHSkyqy5zR7fZf5tfZocDDOQ2Ksc/EAS0A7GQIOK+y8LvDoPQE68T
         re5uve14nB8EAnrEz6kBC2zpHdOceAvnKCRCgmEkyR2icCYMAafokM/n6w6gP/8cF+84
         EekV0mS1weLYB5An0wln7glEZTWpUh4gdi5RescrXtHQHrJfsapJdVoHLu9SCAguXqZy
         WGuESzIcdmDqcHiPDGS4WbXvrFxbR34tjbDdpp+ibtfmqNHH8BaC5ly4oJpY+8Tllm3p
         wRTs/mDHYW2HTCwkfsuq6g4LJjNutjS+pvCTDFIk5DzEIB46iCEEa13Q4EVSfiTzPe3h
         v+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085633; x=1798690433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=UNkU5bvy5eQGJe3lGw7fMFtvg00UToIQGI6XTNp88pwtMHjJWEu7SFEqTJuwTgwPER
         BO503FEyjWPIEchJmGBNYP2m8MdfCzdzdtx1VSbhGyvxTm8SPENFd7QKf6XXBNnF83U9
         OOHLEjK/QBUMGQvltmhb79AZDNq6hl5AsraYGGL/Gej+rdFPJoNVPMMaA2c2ybiqVnvh
         kC8KXMQBLuY1jDplPIllaBaYWYuliz2vaSQAmxcuy1YNnjtLHQjJzGfTKRpXdOBDDzv4
         Zr8ZlLDG7jOil7ifUXPd8qq74efBsBmbq4nx9trOp6J31d9c6yHfgb/AmTCUl0ceYqO5
         qDaA==
X-Forwarded-Encrypted: i=1; AL+hErHK/BvFsrk2lltk9ORLL30Ye9PQQvmCPmmBdZVGZMU+YvlbTpGJvOkVrf3PxyrFHHP8YMVI4USFWlnh3wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzzyJOdNuNAXJDVqU9AD2dXTYbmc8HdYm5IUX1VRk6YnKgScSh
	WZ0+41oEJSLso2XeV1kI+HgHFzwCyNWHznBdjDHmIN8B842RjDQ/+rc6LcCQRY99Bg==
X-Gm-Gg: AZFdTZdAb18fUDDrZ0aUU6Fw+u6y/924VD0kbZbXAdFYeDRolKQidkoY++0IxMjojl7
	d32+OZAYUL3XdrqQUDFodP/bXxpCNUdKrqNrFKDN9IdQZRDpkOUnzVIphGHHjjYWEvTg8k7AYjo
	R7+lPavVQ6+hUufNvmglRaC7N0nIoM+EqsbI585EaXWQH/M2tFq5WZOfl1ashIjss1sRs3Gv22Y
	7aoNM0SAJhO/PGS1FP8Yz7nLmIxoPlA+TOdahvz014qDWjSgxTOutueH3ErvSgPPtn8+ran+NzQ
	bQOxHFt0AQjZlrVFi2weBNgDhBpfqbDQN1HXVPtnnxh5LmsVfkSc4GOHAP17Ss0EIRUDrKdujRP
	zq4vua57iKJBzTdIF8L53v2a/VL84qDS9yFgNBLItU3j+hwAs0YZxnLQy08VIoubkNXX+Fbq88f
	Y56fNOCE0e4HW3/2NEqbMe5il40E/9XLIDrD/ikP+npOSM8uZsTTDp5TMDRg5J2go/O2Ae1j2CI
	NbdX0mselo3GFUaNGb8CoJE1IPeS+gDpx7LANfev/YBEJ8OlfDxzu2hGI5z8vy77R+Ub7i4hMeU
	mCFmWNEMqNq+TRJ4iC3nWt+l2TChYAO+pEaabRoFw9O+xR8+J+msP0D2eigIERAELE/otSsVPj8
	jEx7SrQQ5RQ==
X-Received: by 2002:a17:903:b06:b0:2f5:36a1:5c32 with SMTP id d9443c01a7336-2f767e4212dmr7190995ad.5.1798085632518;
        Wed, 23 Dec 2026 20:13:52 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm11944975b3a.50.2026.12.23.20.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:13:51 -0800 (PST)
Date: Wed, 23 Dec 2026 20:13:48 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 2/4] vfio: selftests: Add sysfs_hpage_pmd_size_get()
Message-ID: <20261224041307.GA2424706.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-3-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-3-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:57 +0000, Mina Almasry wrote:
> +static int sysfs_path_get_u64(const char *path, u64 *val)

Can we use the existing sysfs_path_get_int() instead of adding this? The
PMD size fits in an int, and it already returns the value directly, or a
negative value if the file can't be opened. sysfs_hpage_pmd_size_get() can
then look like sysfs_kernel_warn_count_get():

int sysfs_hpage_pmd_size_get(void)
{
	return sysfs_path_get_int("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size");
}

and the test can SKIP() if it returns a negative value.
