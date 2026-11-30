Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.20.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004735;
	b=3J9OIcjmvkUWrugCJo6X4IvdHIZ4bQ/m4xus2Vyejg0ZbhAwUwMl/w02K+QW+azH05cP
	 m9coYabC+I10Pj0pldS9dW8xQfL/EMfAXF6c49K3ii4qBC4kii4AcUHGTDJ1+Zkvk6obw
	 +YSRthBF9sIv657jwo/MDK0TkJDxKrtq+JEDYPyZDVzA046JaARjvpL606JaIdC/+3WXH
	 GIM+zMiEqpNqRG4iKCfFpM8VXK+TNeChTB7afmjRhlQxAihw0NiDvwicGe0/m/cYMwHRV
	 db0Aub819m+skg19bcslU1598KHVS5gJkNT1KZoUk+nwQjsjoET1qT36vRbvE6dxkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004735;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=HB7F9Jb1Dfb7FPT29Rennts2GXh45gXWRkXd4Pn2TrY=;
	b=WBFCecgUCU/PoOpz69yCpflOvNSSI7e9JoFJEUD9/nne/+g0hoGB8jcjHrYUaMTG6Z9K
	 JWrdcDFauyFZJ30YQHUWEbCRdUVn8/UQhX1PCpOcd06bDHmX2skVYUWGmu+job33BrSlX
	 ESvB3pyNY8/AJsXQ9c+aoGAuR607ylAqjUBbrfpKZPKDwWv1+SHZCBuO4uCZQ3YwTtFMk
	 cUlxn/z5HT7RhEL7818GWHLnX2aZzC2b4AEJAL18mpTnws/Ch+wYy5n97p3RQz5EpIYal
	 DDckF6C9J3eYLbK1s+DMMqrwzwnZOhTieJTdPRWIVEMxAzZoaGKaUSs9rCLyptHiKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.20.220
Received: from prod-dose-smtp-3.daouoffice.com (prod-dose-smtp-3.daouoffice.com [35.216.20.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE633606A31D;
	Mon, 30 Nov 2026 02:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE633606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-3.daouoffice.com ([10.37.10.10]) 
          with ESMTP id 1796004661.930717.140446839821888.prod-dose-smtp-3
          for <>; 
          Mon, 30 Nov 2026 11:11:01 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v3 2/2] xfrm: add ARIA GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Mon, 30 Nov 2026 02:10:59 +0000
Message-ID: <20261130021059.73163-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179583319029.3135.1719122173893517950@kernel.org>
References: <179583319029.3135.1719122173893517950@kernel.org>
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
X-TERRACE-SPAMMARK: NO       (SR:11.72)                     
  (by Terrace)                                                  
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796004661.930717.140446839821888.prod-dose-smtp-3
X-TERRACE-CLASSID: Terrace Spam system                                      

Thanks for the review.

The NFP offload issue is valid. I have prepared a fix to reject
unrecognized encryption algorithms with SADB_EALG_NONE, while
preserving the existing handling of AH and ChaCha20-Poly1305.

The fix returns -EOPNOTSUPP instead of -EINVAL to allow fallback
to software crypto.

I have also added test vectors for rfc3686(ctr(aria)) and
rfc4106(gcm(aria)), covering all three ARIA key lengths and all
three supported ICV lengths for GCM.

The changes have been compile-tested. I plan to run the crypto
self-tests before submitting v4.

Thanks,
Hong In-su

pw-bot: cr


