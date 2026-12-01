Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112120;
	b=gRsEka/R7kOh49fLwbz6UNvtBk3ZFjinqXOuw7Df0WX+O9PMVO+UEZQOykYQ79rz2VeL
	 NT1l615W8umwR7GGKP3w0yauTDeW+6eGpHF6xyXscKExwTfJioFzemfubEAnAzYsE8szz
	 kj2u2jcw7OVYnjBrfQIGq6x62t5MDH03XwMTX69MQorwnyGCo+9m7uvXjXo3Cf6KLEUl+
	 Mks5jkSaYS/uEEEpc/DbK8gTZkKcDZw/p7HOEc0wmVY2hhhaakCJPt/+L1A4Pe51ErC+/
	 YyTkbln/CQiwu2XUO7njUdsv2akZUmDKEZUDs52NS68Sw92kgvNqJmvtOFexmeyNncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112120;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=P27yVr1PNnHEZkZBSzxarPJApUXY4EVFXHPrtfo48EA=;
	b=IGrIVKXJ7TwH8G98QvGdOR2EO60QMGpbDXNALmnqQkg/p23QMJKwGQ/5uMJs+UBZMoEV
	 tsxX+t7EAsCYEA9MYIavTZ5qxqHOL1AQKMjUPZqq7bslPLjDg4Yi22WUQviA/h/qaow0V
	 mDtHY8XxXpNVZnxepqorePQ6a6aIkuV8YCE+ODP5XxOZjSuCgifrbbKjG5kD38QMmrQpx
	 Q7cSBpvoh0DBRhOV06gpjl0rVTQM6uT22K6A5TPjGCIRYqT6c5kVYPuESwtvoW+sdYHpE
	 35LEeXDMeG9AqmKFGrelw1DzLMZQX5uR9NVt8tJ5SFntLt1jMJeYdSH4ZKeH4ftCk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14571606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14571606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F3B9468AFE; Tue,  1 Dec 2026 09:01:54 +0100 (CET)
Date: Tue, 1 Dec 2026 09:01:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks
Message-ID: <20261201080154.GD26508@lst.de>
References: <20261130114711.842577-1-rongh7426@gmail.com>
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
In-Reply-To: <20261130114711.842577-1-rongh7426@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

Sashiko reports some additional attributes that might need a similar
treatment, can you look into those as well?
