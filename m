Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087395;
	b=lWliVWiBwi4LV8s9qJGj2ORUbJOl+5cKhU07Z5t0Zc974bHOAH4JS7uBYP2/HFyTANIG
	 pyP+SIhSIkaJFd8wy7D5Wd3WUpFraUtWgM7ZJWA5dgB9bcNeFJiZiuHJFWv2rKGJRw8XL
	 7lt3vVf3mmzLZ/AELWxEExw6uwyCtgugVfouJOibehRVXzFn/8LzYJ2TTzWSdfWY1+FMz
	 Ex4UaXq1ppeF9uC0FWre/6FuNG2MO6e1RGlbRa9sDr9PJlav+8lAqeWfvHTo2JnC0eq9b
	 qu24EiXFXgjtKajUTsHT4dcLInb/RA4m+QtuFsFJ4eKFTih5W36lbDJavZTNt8JbCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087395;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=LSONlneclhsy5R8r9kR2Tnhwt+gK3OUpwOWGNd/Y++E=;
	b=d1tfMuIuvT8tmWwOxfhtJ/3P6+2dM0KN4xXCsWpfr33w8lKv89libezRRktpxBC+JBy+
	 BU+KE77Ilu/Oztulp1xDKT/j4iKWB3S/N2oPLq+nsx0TpeqyD3mhPbGOzk2AcAv8+GMz5
	 1poXwPv1DdmOFSZIB0NRN29yIV0nF8KKKDwOwYM58AW2FWNO2WjCFCIKQicrv1el5N2zK
	 CCzYrE0SIoHimmq641oRgW47hQHgs170pQQSDhEVer1qs8VRIdATJwcheb/qnv75JlbZK
	 QgIcAi+KCq8FZ0e7Wr9Su3j1AOH6ASbicZoxzznKvFSc/fZUZPrOV7MbtAybZ1YwSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AR4Wve1X;
	arc=none smtp.remote-ip=173.37.86.76
Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2197606A31A;
	Tue,  1 Dec 2026 01:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2197606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AR4Wve1X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=345; q=dns/txt;
  s=iport01; t=1796087394; x=1797296994;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LSONlneclhsy5R8r9kR2Tnhwt+gK3OUpwOWGNd/Y++E=;
  b=AR4Wve1XRhYrrECeflXVrS3XjvE6/rpx1aVTLSu0GHq0Xs7qedO8lYPF
   tKs5hqk4aHzrmlUaH07xQlYI27R4/JohbHOSWfSXQaQ+/PWw/5xnav4pL
   iJBAL0/rQr1U6XVbgtx7XdRS0UDcE76UKLZUPf70kX4mA9Q1Grf5q2CnD
   IdJupeuJeuZNxgnbEDL3HWKZamGivEVXfKQlMvVqnBJda3ZUIxFlO1PmR
   clc9QFNuB7JSgZJletDDBEOczpBCUsRIFVnTkp6GIno1qOOc8iNABcJBG
   J2r9qH8cC5rp66im75Iz9tItGxKssbYnSj2m5hUyrcLzOMm6RMGFsQruW
   g==;
X-CSE-ConnectionGUID: 8x7G8cv+TKaMiwPvFCU5lg==
X-CSE-MsgGUID: bYJM+yizTuGWNkZHZbLnWw==
X-IPAS-Result: =?us-ascii?q?A0BhAwABHQ5r/43/Ja1aHgEBCxIMggULg0xgQ0kEhFOPU?=
 =?us-ascii?q?6BNgX4PAQEBD0oHBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBA?=
 =?us-ascii?q?QUBAQECAQcFgQ4Thk8NkBMCAQMjDwFGEAsaAiYCAlYZgwIBgnQDEboLeoEyg?=
 =?us-ascii?q?QHeSYFuBhWBCi6FdIJuAYUEdoR+JxuBSUSEQT6FEIMPgmoEgiKBDIEHcIsuj?=
 =?us-ascii?q?AFICngcA1ksAVUTDQoLBwWBJUMDNRIqFSNLBS0dgSM7FxEeWBsGBRIgKkBDW?=
 =?us-ascii?q?4ESgQNbgSsmXQECH0QtFYF2AoJRgSNdAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxbDAgDGgUaJgIfCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdG?=
 =?us-ascii?q?xcOAigGFSELbhgNSBEsNxUZBD0BbgeUNIQZP4FoK5QTgmqPEYt4lRmEK4Foi?=
 =?us-ascii?q?jyVOhozg3EBEo0UmVuZCI4KlgOFOYFoPIFZMxoIGxWDI1IZD5c3yUgmNDwBB?=
 =?us-ascii?q?wIHDwKBc5F+AQE?=
IronPort-Data: A9a23:STo7iq41yAAY39MwdcMljgxRtOrGchMFZxGqfqrLsTDasY5as4F+v
 mZLXzuGOfqNNzejKt0kadi1pBwOvseEz9JnTQVq/Cw2Zn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo/KUzBHf/g2QqaztPs/rZwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4ebZ1H1bZ8HyJy1
 vU9KS81cD6our+yz+fuIgVsrpxLwMjDJogTvDRkiDreF/tjGcyFSKTR7tge1zA17ixMNa+BP
 IxCNnw1MUmGOkEWUrsUIMpWcOOAnXDjciZYq1K9rqss6G+Vxwt0uFToGIeII4PTGZ4Ezy50o
 ErMzkbcQQAbJuCC5gWj8UCMtOXrmxzkDdd6+LqQs6QCbEeo7mAaFhATfVeyv/S8jkmwR5RZJ
 lB80icisK075kG3ZtrwRRu1pDiDpBF0c9pXCeghwAKA0KzZ50CeHGdsZj1cYtUOt8IsQzEuk
 FiTkLvBDDpjqrCKCnSQ6ruZsxu2JC4Ta2QCDQccRAEI5djLuow/jhvTCN1kFcaditzzBCG1w
 D2QqiU6r6scgNRN1Kih+13DxTW2qfDhSAMp6gjJdnyq4xk/Z4O/YYGsr1/B4p59wJ2xVFKNu
 j0A3sOZ9u1LVc3Lny2WS+JLF7asjxqYDADhbZdUN8FJ31yQF7SLJOi8PBkWyJ9VD/s5
IronPort-HdrOrdr: A9a23:tPiLnaCOVXI+cpTlHemK55DYdb4zR+YMi2TDGXocdfUzSL3+qy
 nOpoV+6faaslgssR0b8+xofZPwIk80lqQFhLX5X43CYOCOggLBR72Kr7GSoQEIcBeQygcy78
 pdmtBFaOHYPBxdkdvw5hW+HpILxdmK973tuMLlpk0dKz2Dr8pbnn9E4sHxKDwOeDV7
X-Talos-CUID: =?us-ascii?q?9a23=3A8WOEiWkGJmbihTYOprvTLwbZSonXOS3Nk1iAKFH?=
 =?us-ascii?q?7NUVgbbyKcUG+0545l8U7zg=3D=3D?=
X-Talos-MUID: 9a23:0yUHuwjsoki8fYfrwWVTzMMpPvZKxue/CVIxjLo5ncq2FR56HzGik2Hi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551714399"
Received: from rcdn-l-core-04.cisco.com ([173.37.255.141])
  by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:09:53 +0000
Received: from satishkh-l-mj0bbv6x.cisco.com (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-04.cisco.com (Postfix) with ESMTPS id E1E2518000186;
	Tue,  1 Dec 2026 01:09:52 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
To: netdev@vger.kernel.org
Cc: Satish Kharat <satishkh@cisco.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Aravind Dhanasekaran <aradhana@cisco.com>,
	Reese Faucette <rfaucett@cisco.com>,
	Hyong Youb Kim <hyonkim@cisco.com>
Subject: Re: [PATCH net-next v5 0/6] (no cover subject)
Date: Mon, 30 Nov 2026 17:09:43 -0800
Message-ID: <20261201010949.3475009-1-satishkh@cisco.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-04.cisco.com

This v5 series was sent in error with an incomplete cover letter.
Please disregard the entire v5 series. The v4 series posted earlier
today remains the intended version for review:

https://lore.kernel.org/netdev/20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com/

Sorry for the noise.

pw-bot: changes-requested
