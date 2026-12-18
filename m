Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573268;
	b=BnNwftFGeAlzN6ZYU+87Pa6+4buClVWuwBCnERJpPe2IAHpEkHncwZMfqcgKqJlCwE6x
	 h1kx+Igy+kGCpluhNQGZRi9ZCK0iIg+Cn5EpfS0nr9OwIOFYsuI0d2S04iJ+8ROEbpHCO
	 jAqvdIMP47Odsn6k/jMqeMUVMv0LFG+FYDpB60OmOhqhyM1goJImEWdm95CPq745FM+Ar
	 JOSss3kmFadJsIUAwTL+ytbHJg1FEwghDerwnwRWOgjEo1jO4a6xMpmlGFYeEJ2g0D5SJ
	 ITUmr7Ji+TLdaQIj7V2OxYVkvsH8WeLRxhSmSD7w6pAsQklQN57DjrTf8l5TJzgdR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
	b=1ABGW7oMU/LqMwtRaUMxSKICwlAGbVx1TPn9gKc6+N9Vmt0i/IuaSQ3N2m0jcaiuAtTn
	 mLFad8Yp5CCFd5vsZa8QTLraL83CAahM76qYDPRh8IWgYb+qE2o+f+Rc+7VGwufNWwZ+5
	 CPmKWemurNiMCM/D53Ho3NoTr4/ED1Jq4XyGgea1EilXky/CC+aiC58U2D8bZ2wz3wBHg
	 bfDy4XbmdWdWklPOoqEzkKx5V4vXYF+grryVMy27K+cPlV9/Han1LOai6DRVBi9UeoQqh
	 XBZULT921pFMopmOBgZWczpNtbnMqli9ACaLVFRw/d55Bb0Joxncz6i253oRAQc/Giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD747606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD747606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f429e7f22eso36725ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573267; x=1798178067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=HEQvlZtoo7m1BneqNdmHs7D4QJMjGXQno+nBTEVID8DSwmDyJ1Nr91sQRSc3gqGNxm
         oc6a1wRQtX/sMzcGM3hZW2e5Epqj7jh0cXvDn8r2bzXpbj3Ap39SalM5/zcrgSJOkzqC
         RTIw9s/4PmxOMJ+kQhHhcLpcpBt2C11zCfYOqvQEEbJkwBR5FAEgiYLxwqzqmiA8UE/8
         bx2JyFQYA7vW3eo1xwpAPx9YwKv7RVgEno/PcdVk0oZ1f6LyGjK2MgzmZv0AsGzWXk7z
         iDep6lqsF7BYj8hSE2xJZSLWPku+Zl1XbtwrwGU1zmnT/6u4MuEKB2x/iA9MJtS1eVRT
         QxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573267; x=1798178067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=UF7UV8xXO8AHPUevE4XRuDZjMgFV5l73WmHtsfrrbauBGYXtoPP2yzRezDPByDRvhV
         dZzey1bBWtX2LCceT+vshUMaWcigxnPZncmxVa3MqPTIv2af26LNC1Yc/b6nCScRlmXd
         ItiTOOArwCJu2Z2+z8PmJquYe1qCZALeX4R8ygDrtMZea9JyC7+izAJYvPU1/3NP0m8H
         Q+orixO1fCwgrXTz22b8GIWdJSAxuWbOwmg7a+GnsJBZPxxHLuIzw6WX7ozsd7I/i5JM
         oOhLWTBIvWdwHGaqscGZmzDqRpK+r8960kv+HBXTmZLmIvpQOVWZ2T41M+QNA2ZcZxML
         Fd/A==
X-Gm-Message-State: AB4q+uF8t1txLghD41ZuzZPCykgFtiL71xAxw58KNaFxjtadxLid2bnh
	Y24mGaOwz/TJKvDH3BCoDvR/DFbmouQ62Cnb7/Ajr6CLwtTPlu/H7NQabF8wNW8XTA==
X-Gm-Gg: AZFdTZfNRWMo36kifHccgM2HnYtYGt/LGb7NVgS04V1HSUUNv2PIXdIvFPtGdJXeh1U
	p+Y0O59WFGR+1z18dTif3DbmYsR77M/+d0MQ9ul5n8tAZnQf2fQY/+w7J57HAG7afdzOU0VhEXe
	21efn0p/3I4xu4xlb2JOh+x3hOiL1WzWDqNfrQblX9gs5tMzZS/C2yAe93OHDoAzEzV3CR5XxI7
	jL1BeOnK/kJYTlGgr0FfvqtDshAUyusvt8rtggoIgEojznO10TbQmjqxrzPO9bEK6FbLYZT28zJ
	UuHYExOlOzfhINWg1njkTU3P1Fa1tjmyueGtsWrIPrFP+Y37/6kbeGm0DA5r51pt/uHr6obqzFj
	2FCKoJqasbParUTviAOZ4oq4g8R5hWucptfo9yB+IPqZMPwDPq2do1y+3duVixDwemmglIGNpqD
	kzeOP4MRM82slA7noJOdNvakZWSSVfFJ0ewCPHqcgKIVf6VJiDxx43ZDpc4KxXbnYEoEDH+9aef
	ospdegjmbomObJ00GgqzAsCQapLCPE69Pyl0NvW1vVnUpBoN+kWOfWJV8YGdv2P4Onx/UZEQu0o
	o2BNAVAsKc91W5iGXsgQ+mILf8GTlTeaQZRbrLaEgCdDcsbpq9dGUAUuRasMqrBggLOTQWt7LCQ
	Cf3LJ9QNSyM5i
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr1980525ad.13.1797573266831;
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm90515155ad.9.2026.12.17.21.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Date: Fri, 18 Dec 2026 05:54:18 +0000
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
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Message-ID: <ayTKiqFnLVqoKygA@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:25PM +0000, David Matlack wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> This lets tests that need more than the default VM, e.g. a specific PCI
> topology, keep their setup out of vmtest.sh. Test definitions can also
> live in subdirectories, e.g. "vmtest.sh -T pci/root_port".
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
