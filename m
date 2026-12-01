Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112184;
	b=MPerawTVLTd+sABxm3C/JKUhr7QM4boDgpSgMgsJN1tJnHozGN4vTSf7tzCH28mKi9Nu
	 PPtKMJJyHqJqpHnBfs3SfmbJpQX5gypmIMoF1xGh+ZCUUScAX3MO9D2/jHO2bRI/oWujT
	 NUmSGlF7q2nntjRjPOo5WczhsRVLp1jAEM6iE+P/JEuL9pX4wC+s2QIWACWneTM41kw0G
	 4BJLKMISxujoyfnBfPo17QoMmDFDKLnW3YT6yP07JPYIiOci8G0ALnnT1PRlMFm9C+Ybo
	 ikSjgSEF9fuP6e+q68jVYTq3GQTHJ23alo5k+sntIaQEBD7opIBVDqYCg9rBZGtHThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112184;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ukpEDaEj0/kj1mWfLHTfmz6S11xZ6fI93sK5p4UWY2s=;
	b=gY2PTSO3ttMCnnxLXBOrRqTEvCTBN8fVhOZ7ot9ARSVCy/s4keRZUCTZywh1VDe/KNC8
	 usDlLOWJWhythc0Z3MgohKtETLsmuJgtz9GQKranIadr124HjhEtKK2JRR9AjHX1Abz0B
	 dXNi73Mp/XmLOrqkZ/T/g4AudkmHg1s48Qq3cjqkTL1HSFHl4JkoYZN+ngZszwamY9odp
	 oM4pqAC9I8ZzOx0Ok+qGFsZDL6PF9+6LkkDNO+nxSfh8r5TDA87aKO9q8y/nvCBpz/xEY
	 XmTPPNqmDPmh2piRFB5LstD45amCO+cSy9KdXWz3L2/8h5UEZ4762ApmXHtM+PXahPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139D3606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id ADB1B68AFE; Tue,  1 Dec 2026 09:03:00 +0100 (CET)
Date: Tue, 1 Dec 2026 09:03:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out
 request
Message-ID: <20261201080300.GE26508@lst.de>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr> <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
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
In-Reply-To: <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Nov 30, 2026 at 07:49:01PM +0900, Yehyeong Lee wrote:
> Superseded by v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/

Please always send new versions in new threads.
