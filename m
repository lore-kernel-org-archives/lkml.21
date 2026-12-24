Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798097955;
	b=GikJGvjXwZdXP31uUrzZGGpy35gf2tn9Z7vYsPCFDVzdIvMmpvYlr7cH6V7nKFsL1Dex
	 /psO8580o02ue/XRJwQLd4XtOvb2ZT1vscJ03T1hYk7veBxpuAzQ58+VxjFTf15qeaScK
	 J1IRBbCK64sZjCVzObsE6lHjFjzAUgwVmCxlcQbcUH57KR50/qCK+3ds6eOTzC7zvauM7
	 RM8qD3tnTUTxfzaNJ00rSj9AP6ro1kk4h+ifUKYkL+ca/IXiaqxAPz1XmvoONR/dJ7lZ7
	 3N4MpDCWEC4mkEtud+HKibI5t9KfFlRMZ2dgkzIRz3xclYF+SQij38ztQWVB3Mfow7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
	b=zHHGeeVovZmYvfK1MmDsefabZqwNCL7NJQc2c1jaLhfiH1VM5MpnpN9hHzVzsjSBGUyu
	 4uRmu7a71hMdZIhzu4FvM/NS1F3EYsnBL27X4HtUpDBpI9QPDnOzn1gGJl04Nd7hnAeNS
	 B7k74BBpI392scbz+kGoqERexjmIRuiSM08IWufaSZv9A6hP67F9CvW09wEjewb4LZDB3
	 nYPjbLRdK25mR+9NDRFAtlF7tjEsqz6Flu2KdtbS0lEdZhI2BHOazC7XPsrIb+/S8wAPA
	 WUSJDNkgttxv8didSMSmJcmeWlqD9w5K9/blAvmUqrEv//jhlfX1DnmXlqAmrF6mKsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJ5J6XdL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBA0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJ5J6XdL
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1430eec0070so93173c88.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798097954; cv=none;
        d=google.com; s=arc-20260327;
        b=SjPoEOmpufxrO+s6JOYc4eu3EBcZqIco65hHLicBz5CyXQfsDpsEXRtuDV1MIvHB8C
         JxB4pdRHSObBkFWSAq/DHFiFje7ye8buZYSPx2AvFrEBdxIEL8WL7ZWyC8zLET3xN+32
         xrU2EOTFcexPxfwMHSMrgGcuk2mVdhDiHtfWTckfJBvnOz/cwnR2sA2LLgp757xvmoZn
         XnKs74ZO8W1RA8LK5Jj7lMLFZgy3o3qiC6VsXfA5Su+pUafX4rAeb4cDVsX+QGeCXACN
         nNTBqA+2MCZZR2WHzZA+n99yNTZmBTCZtQIPyoc4dvPFfR792GneNYETV3fO7tsRpkWS
         n8aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        fh=ffVkvOck+NI/RvyhqzYevTv2Ha5inctj6zbf7Hcp9iI=;
        b=gxdHiw6+CqHTGyJ7LzlCre7QQeE8JknVP9R62TFgm498EfDPudJ63mXA5W4m+4Jeo0
         EyJMXt7+tgY0shQoi/onkRYEXL0CuOrKmrglINvBpTBWLWhrwxRf8TvlVJj8jOlAyfjs
         cxfh7/4Og6AGcHodVRl9GIGe/SRAWcyUQWFp0zSRiyZz57Jds6PgsY+PAQVKWJHidqva
         WvA7omBaWwS42oRI99TQao8xgUHzsEmUJkGpAPjQ4VI5gzQKdO8KN3AbGIGIWb2+dr7m
         YeQOTS2WNxa+g61Z4Gp3AGgLwoMzEapTS29OMV2M62Pl8B2u4lJT4DkGF+SIQK61BroS
         VJ2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097954; x=1798702754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        b=yJ5J6XdLwzGFcSZQUyeWYZ7PuMDhZqqy8kt12VEiz2czVvCc0nxJubx91bjYHoa0oe
         gmGKvLfu4TQ51/QXBcW8i4izEqKNoOlVSdhtdd/Y2dIijlK7Zv2gjc9sIHco4YqJEZ99
         Dy6huYaZfYNhFyxNJX21eFEqPVM0S3mPw4hwuIWeH9j0G+YqxOqLL2HmRRBW0o3nAvzE
         WpdxMVqP+nJEoqJ67oqSxVtwI/Km54FOf1hfAbyNNX6x2Zw91XVY1HTxygnAx5aEXBdL
         JphjM5WV5ffSbQ2Y4/r89AlUFKGy/qcx3GrwRZN4SVzcsFyNGQgt2GhnwPkUJnZ9hGwI
         TbPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097954; x=1798702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        b=P/5GYauIgMkOB0UzKRJRDk0dWmcWHxm5eG5kLbi5sw7wB8FiLLStZhb+G11nwaOpYa
         /uyk3tdB09iudhc7xyElgrTXI1cZ3H3peGQMTNJ0xXcLjFiiePP12I/r3HEK53Dy9+z7
         MxoJj8wii5jBGZTNwBY6jqpfLPdNDnNG9lNeBflJMRJYj9JYOhqR1xTqX5FYExT+2jqD
         QmQn3d0w5sfRPBU1toPPLUwTHtTqo9sPKj7jxTim5/KPnygsA9O3M0STEHTcyDqwU3fR
         NmvBWotBZCFWdTDOYBNZxFf/rd2DAXdoEFTiUEM5QZA9Z5hzuD0vq2kyczy30+HLk1/n
         Fizg==
X-Forwarded-Encrypted: i=1; AL+hErEXb32c9kgBZI3A0IEsmDB/1IIneUdCgepMWDF8a1vHZ9wXaPlPjEfRGnjr+EJN78reqQN6u6I7VRSGqSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9vY1z+l6WnbVno5x1r4eW81i0Zx2Q7S6PWpWfCPtBODTNgS5M
	oQKLI7DbyNy7hVWLSplPgqjBHv8ommWc3RXZhzUt/rXVva/4hM4GwRcvZGZ4rTjjY0fNIkzFczS
	1x9hMPOn9N0LbCsZxqtdO//aP1xdoQlc=
X-Gm-Gg: AZFdTZdXxXrhx2Tf/mbWGwHxtLygygluhinrsL2AGa2+VPSYmjDDbaO63+RCeGFzSDJ
	5TC8rurUs9/XdUpC4oHspCaQWHEN2THmagEXgMXIB9qV6D+VffllJp72T9ukodv1vSnRjPdv1NJ
	+VNyPZvF4KTEbFJBwvE7zFUhlW2TG/e/T+PxJlfpwe+7DhIpv3AlXFL5Tv8a8rJlVR+w4/3gfqv
	3NE3y+BCjKGcl7spqQSUNVGye2pabSRhueT1apLpc328d8FQgZk2gwZDkqOdqwA+kqR2DdK/65s
	1gonZTKNdAiJVpU5wmZRWxlten3Dec/wnKuM2elMmsVNDjlULyGBd1qeRCv1cJVddGDGuBUHb4C
	kmkzkDcZhu7TqGs7wR248ZK++rmPzClX3H7Ud2HJcWzj3QRmoH6YODJa4nA==
X-Received: by 2002:a05:7022:b185:20b0:1b7:721e:ec1d with SMTP id
 a92af1059eb24-1c9adca511amr10533335c88.0.1798097953809; Wed, 23 Dec 2026
 23:39:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219193734.15999-1-pohaotw@gmail.com> <aylHgRegiekkj-I2@kernel.org>
In-Reply-To: <aylHgRegiekkj-I2@kernel.org>
From: Po-Hao Su <pohaotw@gmail.com>
Date: Thu, 24 Dec 2026 15:38:36 +0800
X-Gm-Features: Aa3M54rqwAYJO-yCpZ9iWIZFFxMWhY_QwExT4S_oGa5a-GAB_EfLRnHTebN5CMY
Message-ID: <CAD5U=y_GeLmGxQc76aP0v_Uyd6FiBZZJSe+EUcjopbvwLTqrCw@mail.gmail.com>
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation failures
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> > This was seen on a 16 GiB laptop running a distribution kernel, where
>
> Was this Ubuntu 26.04?

Yes, Ubuntu 26.04.1 LTS (7.0.0-44-generic / 7.0.0-48-generic, with
CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y).
