Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576738;
	b=1k14edTBdv4S2ZqMG/kwDGy8ImJQXy1ZpC7le09vcLL9X2dCKfOtQZkvfDFU/yZm8faL
	 phiBYNW144DT6+4Yc9eoCHvUkxSHFNGbWhA8/0vN3w0sPRZX4di6ba02WdcZ+6v/5iCmq
	 VMaYjFimWKJzcsIoSDoQRGQq95Gewnpnjjz/NtHi4By8gA1GYfcmX7RnRRwj2PqoEU+eL
	 syZRtoVHbuxrvQ2LqzRstNRH/MqiHM3WU6J7ZBvTMLcdOiY4+hWC43wZfCdVZUVHXY4V9
	 aQykJbX0mnUSMmbuf7rsXL7fwSe19UkzoouD/UOYvaUfvwgPnKFb0TOCLw7IfMSQxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
	b=x/bKO4z7eTNX4ql9Mb4jAJxXWsrb4VUiLDIzBcKCAsfSQJCw/EJgzWot3nvWc4sORBsD
	 Kej2QSrnaJeyfZNhwQTfpZgT0lT27vjOlCgbAHe8pQ6U+kw0Meq11KCXssgOhnHV+upFo
	 LtVolFaebOGMhxuG6Ew+FuC/pdck2dKerK0B5wADdkASrPtGOJfHbfTsbaxmCJ0xy9hNN
	 NLaVFJr8F3js0YCe9mJMxx0opeNtbcUQUuOxUOsn+lKJtm9OMkglH89eSK66/YLzbB3sT
	 z9pmooU7Y0lK4LKp1LA38DhWcXYDVaBaazDCv3EC1A8xRC6cKkwtigNwMRYtZMtqH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C0A606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJbxXmNZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f146d5607aso49255ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576737; x=1798181537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=cJbxXmNZoqBySpSKE1VzEv/Gr+i1c5zkYxhx206/AHhS2VFykc15JSdNjcnpwJivyk
         cAXHMjbCKNh0HVhKRkMm9qhjjLQr9rr8/kQRxkxVqdyEh++yTjPDwWCKzOrlhcrw97CL
         kNeU52XQIERaFT7+F/BCP0USS472qAuBJLNRKajBCf9qIiWkDYM9Gy5fMKWEJ/6zYBUY
         sXur3tcFooP2aHh1j6OlrhUL2YFrTJdlMZ85vH02zoGnt1DhdGjiHG7lyHoKjv9Pww9k
         n6Cw5xU6fkhEe36YozN6GJnz7DH1s9G7P5b/Mdq6lTfLafYgjMmdCfS4LkOApkb3Bor8
         YKvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576737; x=1798181537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=JNNwxUF3f3IjP+AmB87ybX0m0aRM+qgAHK/B58TeKK8PRZ2fTfl5+QbYfCKK5Gmq+X
         nAYcC7ArP5Ew6B/x3BH2HlEQ+cOoLa7B/DBJ6hh8MrtMe2JsLSINyG5uQUPif3piQVxL
         keRaIidgqbozO+AxLHXJQULBtIF2F0ISBfXRLUdYq8dFFrAwX6S69CouxRdjJJP+Yd/g
         VnO1eKpLLRVoxKmtTb2k7rcVIbY6hYdGsw3Usj2uOgkE9wcAFVCReD7ipmUqi6w2uqAZ
         BgXElO6HXArYclWHYUUTnmTlDY2SR6z0z7JUw6H/tTElv3PBOlBfeaet8TO6Vs2elEGK
         udIA==
X-Gm-Message-State: AB4q+uHuZL5vJ46R+/gX+vPmF2eJOrJ6Z141u/mks+PcoanrUCXqfmak
	d/9mkNEEg3goZ39h0dBkEZUIHkQokeuHzN0seQgKFx10xXweC6u53UtBIR7/PXODeQ==
X-Gm-Gg: AZFdTZcClApZB8LvHmlsUB0vfgAbDiE8vx9GEyVh93ao4XbybdM6ZjZ5EcVKYujyELL
	zq4+YSuK99Dcgr6LT9LA+Ih/wJ/r4IvMICHRUFZf8Pi3fTBlTQ221QaccRw+fbk+9fdAomEc5V4
	TkV3fp/+SDq7lzaHgTS25VHL8sxT0IjNqg2brqX+FW7oG/TjMdKXqW6hZ8xJ5DtBY7XCmufngN0
	z1VKAIfCc7nfkugJfftUjzIulwtbI5LZpNgx44+bjxmDIYNY7+keKJoBTYn+w3Mx2Po9aRg21Tt
	IP6eNQvdRwXUrmWrxRM5h1FaLqs9ozzwcJPRmMsVjb6ySfO/QWB9211Bgwj0zEQ90EXYU7Ov/Oi
	cSuAByD/ZPlX8khYXjIv4Afp0lD0G8hXpBPJ5hawG6h4usf34YhNQenWab+buh9IUSoQdsasdE4
	wu2bNsvHHZTG73SSbZNt7MS8VMEE5EReP+QOyKrd3HAlnzDChn9Qpt/yA5xVONCCGubE3myrocF
	+kwPwFfjN/yN34gI0KGnq+F8R0vZ50WJ4uIXkeKbNpB7tsaM3UJrh1F/o/XJO/G8GcrzkUxwhbl
	9hp3jJ0VeaCj5sNqF7yJG+xhvMmsIbfP1C5tsHWRQ9vrjOKOZwhQRjTR0j5PFeKHORxwBSr8k0m
	FuBbYAQXRz3sf
X-Received: by 2002:a17:903:196b:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f56d023e1emr891455ad.28.1797576736918;
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm90527455ad.66.2026.12.17.22.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:07 +0000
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
Subject: Re: [PATCH v2 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
Message-ID: <ayTYF9vwUoVnH6BV@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-10-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-10-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:28PM +0000, David Matlack wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
