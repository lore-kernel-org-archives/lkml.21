Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535525;
	b=09aiPWAP/lhtcjN4ZKFEkrXYK7jV4UhTFcbrSpzfKAlZ5cp2nSLUoTlsVVakKOJxP+Qn
	 JkaY9vMw+7Kw9m6RtH8hZhTsnQg2hExTwrgqEfB/JH9RysDLsRMKJANVAjb6m+mU767hv
	 BomP+beZi2TLBdP3xb9+wjWgSEhr1tme2DDvCXE+nV2k0sgx46fedxUiD0w4xHt/IS6Ud
	 U9SRNKPDMy4ysktBqBCdMT8me5q8rAnuB7DiuUNleAoR5EtIxP5eiaqyw554GvPl2zLuE
	 Lz8uemvGeac7hzUITDczcCFVYYTUBsNw3AQdPMUjI7rNlwK+Vib1lVW4Iypfg0R9D0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
	b=sEjQA8B+HSR1VkQMqX/Yq9uloN+Umr5WDNI04kRPyVJLBG2obMlRhkzPY5IqtvSzsep9
	 eG2+vyAhbQhyx/PxeKff0+emVYaGWgykODE1uwQxd+/+U/8pX8fFakqjry2fNgJRvfN38
	 7Vvl4W8OrXp5KNrq/04X3/xWIndGNXHJMVBmBguW3L2/P/k6AfBGO4MMPj2BOvdtR15Zl
	 O3w13Pcna3Y5O1IGwfMCgGSbqngjGv8PtcBWDl3330uBpfNatr+CtGyA+8HYuZPkf2R/H
	 /PYBP7J8duAfqL6vOnHMQKxvlwkmXf7YjWRToOeCznSwvzMlMuOnyxn0gl/wEOlreoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB43606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB43606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f048bc09d7so17335ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535524; x=1798140324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=eJsp8cKsW26Mz7Pll3CFix65E63+GRi5aIpHtbbpyHBvATqALE2UesL3vPROZGJbgb
         8xjVgcG1qCy+Q8/U0zOLKxAInmnBARAaY052tiKI7YmswN3NInx5PY3bVQqN5J3ybTdP
         5Y86QJWPwPaqRYPbyylL8gZ6OXd441mMVKNprGg2vE+0PCARwlY4Aav73lfUC2N1Vzce
         hdsTzWsgPYEd1pEFEiA5vNwwajbdItNKQMMgKaZ9PQKPQveb5i9FjeCgJgGleDV7AFQh
         EKCwM5Sq/mTcf4QY7b89DbaJo0Pe6Z+d+ceoFf9MC2QGtbV3iG1HloaU2rEnv0tCRAzL
         dqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535524; x=1798140324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=A6/D+djddn/0/LsQZqM/LzuRPg2ADcYXBVsdxLtYTXZG4wct4TR/WN+9kzuQF6ze3F
         ceWVX46Bta/2a+PDJC68Ulw53lB5r4RZcHiWdUejuU52oen6M3SpzRmAeu/AfKB+R9qL
         gAXZcz2VrecGhtbU0ny5Us23IqNFbw5JFSOBMxrrmGONZgLpDveU2eZY159LWGPAF9hP
         BefUF1Y9J22gd3mDqHWDDZ2KEyMuClb/icn8VEGFDh7tyDPUDe+yuog24RETyut29um+
         ZNmobHzT+VoVw8iuacVfvF3NR9NG1Y1i4CYrwv5HpPFMMndcye3CD3p0BiACCpzP4Bv0
         6aYw==
X-Gm-Message-State: AB4q+uECukdi8PREmqtXLp3dZUe5OUE6EXWulEZfU68u8BVlETdw9maL
	fEfVcstoipSjskRCkVUjqidkl9sZnRC36+G8ZZmpOOXHsBfONYTB6Ej27mTkoi6f+g==
X-Gm-Gg: AZFdTZdveefahnQ1iW8k5VWv5F8v3ihkmo07xmODPzxHqH4uH9Ms3NnkFi8Rc7AzlaW
	fYLwH5LSoUsZWPS50LlLUaa/OsOCOUjRNSwJ43bLrK3uYAQYU/vBU82K/KmmRwvvELYrtUyfkDR
	RhrcMawxM2f8ArAlPZU1i48e7lJf+qSUpwiox+uGTlnUSjlBsdIZPsRbpDqqX+b6Xz7nUKhfJ8D
	+he08SIcBVNfhFQTgWdjFvUlkgaT+fBn2aGTRHnBjl1i6/+KEEsWarKYwImaNnrcYfCFYXD4J24
	obeF8CwQnFyHO7plC6NW0RTwd1cKtqw525pbsm5sEkfXRm3nxkZtIDqXcn/iNQPD2gmUH1VqgVG
	493Dxd2IodeuPr7DVUg+RCvnKMd9hL9LJdPbL/NFLA88i64IiNN+Ui5fBpIIIAJzgqSNU5CabU8
	CEyLyXR8IzN3ekPWH1BdgS9lzRccY8RXaLqqVSfjioSU0iqadLmGbuXn2ov03MhogMvEOsQ0xDC
	SCXKAgCZ3uHHHGU0lEIMwRzJTOgAt+/rbKo0Ns+e/ojA/MtQs6hNy4ekGFu+Gt5tiD3MPuAl0il
	u327TF/FXZ0Gxz+qxzau0y/yaADhLJ8Hhl2ZmIEMmSwYIeUXOqeBAC5ibbmITEehEVXubIgnt1O
	1HwFf4XpYxev/
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr559555ad.13.1797535523556;
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm6831275ad.22.2026.12.17.11.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Date: Thu, 17 Dec 2026 19:25:14 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Message-ID: <ayQ3GvUiv0i6tGy4@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-3-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-3-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:21PM +0000, David Matlack wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
