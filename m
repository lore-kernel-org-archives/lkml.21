Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631402;
	b=jPV/DazIfC8rjxBwgvcFKljFZDfb4PW6z2fH9a1MXdESpdtXswE6UEyy88bWPZlA2GBl
	 VFNjDM21EHzKY07I/7p7iiJRIgdH59UgliSNMT/SLa1JswLX3hBXU30OZle/nd+ba1zkb
	 qRxLD3QfR7SmBgmaChKEAtiS5pMgMUPmfjpbbtLP8K7i7UC5AHIJApQ7ML9aj9FkuUKLQ
	 9kyxqmXHTFbD8xRFKLpLiBTRrYemHpdZA9slFveVuWWvJhQLQF1mMqPFRL9HA+BCmcNEo
	 yK6a+WnWpbzb88Lzf2OhxUxFTCcvcc18E71bEpF7D5TM1bhswq9MXVzzq3tW1CRG0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631402;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F+5c03/P9Gdmav4HXtZdXYSkRNEtPVw0Grk6DfkJTe4=;
	b=5FqlOXAKGGyal6fX1jFho1AoPA/nnjrt7Kl7vDoSYkDeqrIpKDonuw2/fa9fe80jTU95
	 ZaNcOx+cYgw+7eJss6Q6guheUunhQ0puXbsSyfQXkORNdNHZKvjwypobptjNmJvp9X1LX
	 o9YBQctBcocbajcx4Dt9xivKV6Mc29g8Tf+KZd0V/wCqqLNuu9XF0qIo05E8VD4SGr7aC
	 gNJi75lYAlCpTpKqUPQw1zmxDQM5uE7GW0PvMcHw5bKDWlKegmwI/KNngFsPv1hwIjIhK
	 wIpCjOAzISJXfnisYgfv9uaUBnMI2W+Io757E/TDqTruvDY2Va1CuknjDWk+y+jYwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D49D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D49D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 1B140246017;
	Mon,  7 Dec 2026 09:16:40 +0100 (CET)
Date: Mon, 7 Dec 2026 09:16:38 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Elkin Cruz <elkin@google.com>, 
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, Runyu Xiao <runyu.xiao@seu.edu.cn>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <axZrNOie95viMVPz@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
 <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
 <axZiiaVsQr4TJRRH@8bytes.org>
 <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>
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
In-Reply-To: <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>

On Mon, Dec 07, 2026 at 03:43:07PM +0800, Baolu Lu wrote:
> Not needed. This is a pre-existing issue, and we still need some time to
> discuss it before merging.

Alright, these changes are now applied. Please send me the fix as soon as it is
ready.

-Joerg
