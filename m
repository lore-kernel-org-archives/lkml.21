Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535592;
	b=2vISLzD8W3tGRKbJBQBtuHyHlE/90Ss2xQftu8FgEh9inHa6i4+50vivapiwQ8sSUntN
	 2LXWCSuiLg7OcOnhGOKhfjWKoZuAKWNqgvQ6E9sGA+33eYzDeVavNWZKOn+r+BsX3CmTe
	 pdmuDnvpT/8SOlVjkD5cmk2a22dgB5kQtAGuk4x1w7MaIcNeN4JFV+iIHl7BftNwZ1HrH
	 SiEr7YbNigT3AlBRbC85qLKKMjK0oDA3daPyWmB7me2NbTMISyUY9iLYOWplxPjy/K5q4
	 4ba6/DS6fwtnI095OlRCbrX7G24Mu9Lx9WV+D7iYz1Qa4pkPwuC+MUL1WEe3YDOnEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
	b=CyNLB793BXeS6mSL006wwQX3ROKWaU5eDiOyHtcuVklYWyF0w/3N8XGVyqKmI/yW2clr
	 X9oMj36qlCFiUmZHumwWeuVe3XicQJk+y2Se92u+gyQTAvHpcGeWx87pkB7y3a7g5gEya
	 h4UoTCsWufv/ybzhj6K9ZD570G2RwPvWCoprVmks+S06bkZtZ1yEma7HAqDxn5Bna8jFr
	 7/UTQaYSuBL+8r63cTiyx7Uj7HYvesZ5l4PzDIMBw9WwJtxZ8Ks/Hnu2NtvcVX+j9ZbkW
	 CM/lWkUPGvEP+0rAbNCtfgxuaSa7ARj4ieCvLvQIxl6VxaOLI7IdCdP5lPumHJ2dMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CA606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5CA606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f146d5607aso18425ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535592; x=1798140392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=HYuVGCnl9mSEppMwZ8WsnJ1KftqRRl9wc9tQHA07M3LjVOTEC/hDSZdpYNkkZtimUq
         cArKUvM3c+3YEcer+skK1JU46sDw32cXeW3KZri77reXD6TulVWB5V1yQ0KplboZCpFW
         +QIF1hOKraDc3UIwd+kLAdYnZxf1khBLaS/jWb1PKvg8fIo/jWq3rORwbxZlPuQT5Ps4
         pQ9Mqi5A/ZS05DyQ2HqHRn3aarvu5NktAMghCCe+xmrzs9ldM15MqPLpu1hI7lLx3WQz
         g+LyM7027eFfolvkcls7Koe4xi1oMMmasYmg+czwChmECjPoJp5HJsLAvD8H6hXWrzWp
         eHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535592; x=1798140392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=1jkWqOdibj5fKEjzRS7dFcwdfENqXT1DWRb8baW0IwC1Nlbh8pxoTBiItx5xWxG6Qz
         aamAVb6jhG1fO7j3lpgzjjV6VTuAh76yY9I8M172Z4X9M0YbewbxWYzjT92/A/KraTtW
         3DxWn4IDdJz1lpdMinzWZV5MRReJ3aiy6S074h8VtWlJRpPY9ySUxNnt82DETW2eekdd
         t7wnM4ldsfm4MALajzKPWTwPY940xweT7nh1M4Np9E/Qm+HYpuoqxJ1Dy7fFA9z1+R5w
         +BtLnSJnLRF8pIg4S97mYU6ybthcXVKJ4SIm3lxyD8UPT1Ta/Do51P6JOQtL59Jfw1I2
         7wnQ==
X-Gm-Message-State: AB4q+uEvXhc5amWIv5UqBaq7irr5gvFPHtLxP4Ueb32wuSc02x0Wr04g
	cHEqtOzpb2EXjQpGx7pslMqkJWrxqzPqEqnoFjg8i6YTSrjuqlum4NZdJTP6aP/65Q==
X-Gm-Gg: AZFdTZeWtG20+O36OsOwOuyETW38PDbrfK3y31ax5JiL625zeWThpmHN5liI+jn4N43
	TmVTKkrY+ktztgY+4ZbiNLxHwVhU2aIh1Y9Task/ZHyHUoT98M5fXwDjPjfs80r5NTHQTReFCn7
	YOKdtKLzgjLFCHSlMD+HGT8gKAUthy+Vmd4gTJnxLKK+Q008GUcphc5+JLMpzWCj11ZfeO/d0mT
	C6VlA1NY9u9S2TBGFkGTT5/MRPSpRJ4sLpsDNMbrgRUGqARMe0E2+4G0yxjsBiMZ5c3ruohlejX
	2dPHAyEk439P/wf12vcxhpYH5SxiWP0Gooo8UYxO/J9a7RwNQawXVpYXS8vmavAt+ohh8DMnepe
	jFEvD9jqm5I9ELXS6iuh2t/v8WW4Qry2ucllLrx+W7M7izpc+Yyk6nUxEA0fdLbiog6X+Ub7Qyp
	rjT6ZkZJdv9MApodae0blVVLm+jYcafvaZA8SAILSPWrbx+yhbtMm7W8Rxtp4h7Y75rjsTaQL94
	ioGsHjYJD6yCoobs7E8F6dIw9Havrj3M0A2nSGdGOqSbB7w+dQ4kthk66koBf05NAJAf4VIKHXL
	Kbghp0kTWQ95P+QCDTUJDHX4j5O4oHJzZUVxkYALeYuwp7I6PejJyBLTd2xGkDeBM4WL9D8+soZ
	cshUxOZwVH5WHjw==
X-Received: by 2002:a17:903:32c5:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56723de63mr523525ad.18.1797535591389;
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17413905a91.5.2026.12.17.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Date: Thu, 17 Dec 2026 19:26:22 +0000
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
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
Message-ID: <ayQ3XpRDQaapCKli@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:22PM +0000, David Matlack wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
