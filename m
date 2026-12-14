Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230956;
	b=vycHmu8GdghJP8ng0G4/wxwUI30UkjOKzVpyYccap8SNONvz4oxOgdHGSu49rlOUR2VJ
	 ky/x8fcz184LGvUKDNTATALE9Z3NBSAXFGD/ZHlj3/ySQ0v2dzVsv4+LZ7MskKgNFSoDT
	 4FWb7mQE9Vh9mvHvDBoPv5i23Smv8aQ7pi0F62lmC4Ndcu58j263tBsznqN0lCO6t63vd
	 CotdG/TW2+W1/U8xiRW9lprChjHVQS6QVAzKSozH4DowbnnUaIfWA11UH1kboe8RFmeMn
	 0WP9kOpm1QFKaEuQ695gR+4HYrxWRLEkUGdpLPc9xRQoXu2ehqISSKeBsuJr+0vs85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230956;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=OtNmvNHygnbSrM1twitpNITn9bXDmAA1lpsw+HeI+GP/rTr6AR1qJhzQVuOAiZhbyC2J
	 CXXrrJnuSc0A6BcTcckN4UCBNStOC6NfVrzZEiS1L0B8FxR56Pmj0GTRUOSMUbH+Iv7uq
	 8Sc6xLtV8fou+qaB/mek+DZR3Q6fIoys91XomqsB6sH1F97Ug53EglaooUIkaiO3+Nvki
	 /Aha0gf10SkUMBpJgSsYOX7WpZ1jeY8sioA+RVa5+eWuV8nRBgs5FIUp10nNdP3XVCtW9
	 q3p8fiy5z0ehMHNQpbwWceveewC1Dgk7QL7u9zUTZ0UYiVUO1497DC2O0D5cCl0Vfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2655606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2655606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7977368BEB; Mon, 14 Dec 2026 07:49:12 +0100 (CET)
Date: Mon, 14 Dec 2026 07:49:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: require authentication before property get
Message-ID: <20261214064912.GC7653@lst.de>
References: <20261212032432.8938-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261212032432.8938-1-bugs@stellman-greene.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

