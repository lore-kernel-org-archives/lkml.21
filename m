Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291351;
	b=4FcF6wwe3n9zJ8XfSwMJ4MPkF7D5MpXHwbYYiZmvHOmu2ZBtp2mwVPVQoi4u7zPEg44F
	 kKsOsNpx76WFSsWWzId6LPaAcfdUxGhzTD1VymA07HRGY3wgnYoOs4WGlKAJAaPjlvAD5
	 X5DJDXkw9rSwAAchtMNFtlDCLzMNW8bFMMjD7IYLF/8gyaCG9tq75obikMWFC21mMUFtD
	 QhP1cchy+oa2obZHrMNI9rGWivldRH5o1cN48vJFVLRyOP4SV3rpL9MULWlk+ht78F8Qp
	 Pd/0ljsnj3gs5+hs2M8F2OEZr3eETeo5qy2esIU67HjMQ0AstRftg7wnP1Yf2/DNZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3UO5LdwxnkGQb1fXTIojVDvBCSdBDqCm+wdaI9m8I0=;
	b=h5DQ9Cloiuybq5pdlibu/OMjGR9By9e205NnbLHoAyRHUETr0VUTDQZcaUww5TwcfgST
	 7uzX6gQ8YhmCEw8bcZSewsZ8gqt/5OWTT5KTJSOz2hyjjNuuElQKw6TV1hs2kBB/Oi4M1
	 ZFZm9g5UzG3JpTjV7ra037RKnrsk8cY/hc5iJPvZVg5m+aud/hw1zvVD7DM5cftv1p66o
	 wIRKuaVaBQ6q/7SEwwLti8DApQ7bwFeq1osgMHubyVxJHL4dFqS45S7kIgyOVAi1QgtiT
	 GMm7VMo2djVP11if6Otkrl2rIZOj5DQsTI3GuAREo5nktOn9wJ8aNlNHy7jutjJrE/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcYJ4QhB;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC14606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC14606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcYJ4QhB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Q3UO5LdwxnkGQb1fXTIojVDvBCSdBDqCm+wdaI9m8I0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291349; v=1; x=1796896149;
 b=rcYJ4QhB25gU8utWJSS2ItnA1GEyyCjHhLV72vn8YJbdROSYl3fE7Lu5P6qgITxvxrJTi68D
 X0q93cts90tsP/yQ61u4oZUN2bbsz8+3fuMKg1f1T11GYJrI4rvAq+FW276drCM4Ps/micMzpL0
 E04keRj19IWKt9nYxqfwLDLg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 83b484a540f0c530;
	Thu, 03 Dec 2026 09:49:09 +0000
X-Mizu-Trace-ID: 83b484a540f0c530
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] KVM: arm64: Align the pKVM selftest VM's stage-2 PGD
Date: Thu,  3 Dec 2026 09:49:06 +0000
Message-ID: <20261203094907.3727339-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axB-9fPGRG6W-XeZ@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-3-fuad.tabba@linux.dev> <axB-9fPGRG6W-XeZ@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Vincent,

On Wed, 02 Dec 2026 20:26:29 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> I believe the patch from the THPs series where I make this selftest an HVC and
> allocate that memory with __get_free_pages() [1] fixes this issue.
>
> If this one doesn't get backported, perhaps this isn't necessary?

The fix doesn't have to be backported. I'll drop this patch in v3.

Cheers,
/fuad
