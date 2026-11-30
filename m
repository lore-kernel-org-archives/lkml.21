Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028729;
	b=tr2tw11m8NqIBv/2wnFwZ0FG0dDxAHLzrQaDzfOqvF0TmTuwU74MbKo1Nf23ayIDOMeX
	 MgClsifq/sY7bSzBwtXCm4AfnJHpRyeWb7dT6x5gqD9nw0Q0rDlVpiADSFyaqQBgnk9An
	 wkGVwbMBFbl5lSLIrUVQmzmq9sYiRQtZt1NE2AKgf+luJjNOts8OiR8UHY9ZhlJT7kYpL
	 HhgiZVnejE1aVQXlQA1cbZ6d8au2a29uL3XWRrWP+88EwEEEv4ci6j9unVJsXYYsOTnVt
	 2mpvDqPfHdd2SUQTTOuvCgh9/nkP/kcfmuDof0Xd6vo7Bl+xM1DtITYXrJYfwEZtsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028729;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=2CW+eo4R3DA+mlusTrwN4AhC2g8aCQDF7lFR6wwmecA=;
	b=H3y5YCUcd9521pqsybR9ZwhTBEuaCHEEaCLahsvAWU+jGRZuzBImZGLToIQVI3pfUaHh
	 r2BzcYRH62wGDIVkLOkE1VrEXwtSZ5FHH9G+Ij7b4yYsll3Il3JL5xxYRs5YOOtHvzjWZ
	 RM9vbOxg/HDlsoMzG1RXAUv6tzxQZv+LhYSfxC2cqSDwNHXi7rMZn6BDantYa+A7r5/dZ
	 WUFz2KZSBmk6QAw1AhAzwFTS9s9WSOBhSHZMgSz0RIYyy9VRHzcjOhNbO/oS6DaUVwgjc
	 ZjPvH6vNZwWyOEYAMroEfLotFga20jH/5httDAscFK5w+ROX/ztvBSS0q5OzsQfpY/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC85606A31C;
	Mon, 30 Nov 2026 08:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC85606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7541C68BEB; Mon, 30 Nov 2026 09:52:05 +0100 (CET)
Date: Mon, 30 Nov 2026 09:52:04 +0100
From: Christoph Hellwig <hch@lst.de>
To: Luke Macken <luke@phorex.org>
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 AM6B0
Message-ID: <20261130085204.GA11547@lst.de>
References: <20261128061928.337587-1-luke@phorex.org>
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
In-Reply-To: <20261128061928.337587-1-luke@phorex.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Please write your own and on the point commit log instead of this giant
amount of AI slop.

