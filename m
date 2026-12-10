Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935170;
	b=1bzz/F4An03mcv8M2UW4AESsqIPZsF0bOo4qyA+RqKkZOlENSNkoTJrD3hUBAj2bA/TM
	 jUCo323hTAc2v+ZEYxsysq9hnbCcLbQO5A+xAoBOzeWSbIyaHwBPTHRZS4zzIx+uR0JOr
	 fPuwD2aLpUZ6cs+sYBmatvoZkL3JnYcE2R/aCEzhrGP9usFkBc/zO/lwEwz9TKULrSG7y
	 WkrnyY9med/VngiaGqjH+UGO1pezL3kNxLpaE4upARA3SXg/F745G2EmxB/FQodkQ30WF
	 sJGPviyhZgpZaLaxctuCb52qOl8KpZ/b+SulkF68mb113s6bph3l4Ctc1xBlkcgA3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=cdMlUkm89VTpp60Mts/OOYRenudaZA2X74AWI7NYAJA=;
	b=Nj2b6gcfiUjjW36vdM4dttipZ1kRYHeZD4ftDzCe87MZ1yXi7SwcjAp3vHgq1XcPtCkR
	 88etwcuG/cAqmwLjiD3DsSGxhkEreOKmq/iYVCcH1dIbU3fYI5jkwnjtpZeLPTmhBgofL
	 svHATvSB1m/XNiwxLDGp1y38yF4twe3Z+sULM7iDf+sMbvgTlIme2zkmnUsP21xNDvW2r
	 9btGMTC5gwmJIE010rUX4Lhk4EI2NrBFUsFwj3XaGORY5yvu1sCrfpdc+4CuUcm7ucJUh
	 xzQPpzpeqKpY1NJvQ4yEQAetxd5IM722u7wg6TOGt1iXJ6qLiu6omFfLjjEHeGyvkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=Fn7wvtHF;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB36606A31A;
	Thu, 10 Dec 2026 20:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=Fn7wvtHF
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E8631D87AF9;
	Thu, 10 Dec 2026 21:39:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935161; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=cdMlUkm89VTpp60Mts/OOYRenudaZA2X74AWI7NYAJA=;
	b=Fn7wvtHFSoDO/P8wNSqtenMJg5lcKeCmMeVasWjQKJeDPL0uXuRa3/dF3mY7K5Jf0CYl5s
	bnxI1t1GEK9zxVv8bOw5CKsfiFozmSf0eATkIfK1xwuUtaK0jSY/KpBMGrXXG+YVNW/YXU
	BMHQyJSpNZiJRJQy4NYGme9F3j/TzIeknmRh6vN31xM8UDa8qAY8GrWPoHqF00OVcfBmOR
	pPumxABmB3paGeMNYWrnQPc2lISHgwTkA+zIkJqAw48Rts/XX9NlpH/Lu4JwLyKqZSGCOo
	OksWoc22hPYC+HWdkj3qzmohcvgnaLe3/npzYj5E2VcQ+oF/csjf/V4iYY8EKg==
From: Michael Auer <mick@yoxcu.de>
To: Shunsuke Nagashima <shunsuke@nagashi.ma>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	James Prestwood <prestwoj@gmail.com>,
	Conn O'Griofa <connogriofa@gmail.com>,
	Tawheed Makhdoomi <_@tawheed.cc>,
	Fabricio Akio <fabricioakio@gmail.com>,
	Orel Fichman <orelmz@gmail.com>
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for failed connections
Date: Thu, 10 Dec 2026 21:39:07 +0100
Message-ID: <20261210203907.1747435-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
References: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Shunsuke,

I tested v2 on a OnePlus 6 (WCN3990, WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1)
with both patches backported to a 7.1-rc1 based kernel.

A connection attempt aborted before association now logs
"down (never up)" after the vdev stop, a normal disconnect still takes
the vdev down in ath10k_bss_disassoc() only, and Wi-Fi reconnects
normally afterwards. No firmware crash and no failed WMI command.

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

The suspend numbers from my v1 test (modem asleep 77 % after an aborted
connect instead of 0 %) should hold for v2 too, since the code is the
same.

Michael
