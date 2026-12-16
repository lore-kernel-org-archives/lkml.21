Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439632;
	b=jAptZKvqVmv6PFjCT3u5nltOP0acLQAH2v6oZZgDL8PjvvWlvavl8D2qhXpjy1xa4ZX0
	 APrC2pXkyYZ3HlYW/S6kMhEmYC0DSS/BCkhKBt1gn74ZdSOJ0AUza+Fnm2H/+DDe9qVHY
	 AOl61OTb1ZC7e5fjTPslg3SEEA39cVBhZqU4evKjRud4jJ0cnl3blcZHq2SLG5x/RUlH3
	 BxgBPKCZDZm0PRr81gN3dOLcM2dvSc8Z3K/M0PkptpxpaUjMlWe104jGDnqXw+U75Ptnw
	 ONQMpc+xDOCcV3GQa2CRdXt0c7sCLSJfb6Mr7oQT/JyyDK0aNBraquvpWZjlIGtMj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439632;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	b=WOiNtiEc4bWF1aM82yljAFMcc37owI10U0HtjhNn8Nm6n3Z+b58Q6Cg6sxB4YwM6EBZF
	 KTm/6+4OoDQsNYYKuPAcgmkCqHdUpMPPPyDlm1YJtlEe5bCTczmg45gKqhlK9Iw66kdPx
	 pGrLVsGODbDJB86GtgM7cp5Bs3GUnAS2Koz3PWWhSuuMWw2DyoD7xGjYzajWEycznGpCn
	 326dhFAg5A7ETjEgMvBCT5YWHTTX+vTPBLswcr3EpCdRi+0qgD89oe3P3Dis0J/syz4RU
	 Ej5qTqsOuTSpPKX1KNqpLo2oUj3NGdr8pl1LNFsmUkeKk8JA7xW7UOeXwlaCZTsXBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8;
	arc=none smtp.remote-ip=104.207.68.29
Received: from out-93wp-a29.jellyfish.systems (out-93wp-a29.jellyfish.systems [104.207.68.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2B9606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jqKZ8658dz8sWP;
	Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797439607;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=leBCEWZ8uL8VbEWKvs+xj1GPvJfw+SeGwpW/NcCllw3p52q5NzfvibTJepyxGfmXm
	 XJLQgNDOWnw3nhR9B1gSO5AthEhadtSJBOrfsjTpWi4fz8573zh1iFeiJJMM5eZeZ9
	 P13L5yu3ynpS8LzS6enyhP8sTwd0NANYR34VmAYWzZpX0x373/+5rEM8fjDUPCUiUd
	 RqyFR5oWp37f+c2QiBPIe1nX7QYx0tGGmAhiCGdtzbkvQc1uWrmqdcCioTUledE4Ds
	 HLgUVtysz1RkKhflVfdYy3zEMasPYQPa2+2H7/ArNgyp+/Jw5/JeXscf6RPCJmrDk/
	 +Y/PmMiWnqMfA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jlayton@kernel.org, cel@kernel.org, alex.aring@gmail.com,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
 adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
 ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
 okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjguzik@gmail.com,
 zhaogongyi@bytedance.com, hi@tychen.cc, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/10] filelock: share nfsd's delegation recall filter
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
Date: Thu, 17 Dec 2026 01:46:38 +0900
Message-ID: <179743959834.866857.15290702958999756392@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi Hungyu,

The btrfs snapshot test passes both ways now. :)
With patch 10, I no longer see false positives across superblocks.

For the local F_SETDELEG path:

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks!
Tianyi
