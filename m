Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913843;
	b=YpOrZHUQdqb6xyvfjXt7FzIoSp9PDuiWC0QPOsUTtvUeCVyF2P95fz62Hze0Ymj38nI5
	 543vhORXNNnUSL5nNdwGS7/4Ab9t+1BxQScMEMIrJ8qxVroQPkI+3PyConP0wRWSCBdDL
	 7x/FFrc4JNm8VT0QXeyJpA2MD+lmxgBd5/RmroZgrwHaL1Ly/RuIPtMK2WXJItX1yZTGq
	 N4wq/2otZW2/C5jbfbwZhoVQn01napIQWLJ+qURU8T9buAy0rQz1pUwlrNvGKLVmZUZaU
	 6kLntKmJ/mo7Sf8aNyBo3St7Fvr7QsCTF5kjgYo2rGrNhu6wD70fN+3BzWeAEh6wdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913843;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=wdcGwG7U6MgbXtRG5Gsz3Xvj+wtnBoAgof+GgswnL7kpLS35SPsdgzAE1jYyps4Y6aiy
	 E2G65cbXa0kHnU6LcMwCqxpMq6phoE9sHuYI2sAWSU8xyLSwYKxDrckSQnW5nGSx6/5SD
	 SYKAJclS6p0Yr857cEzX3xj1eeOrglccA7c7QLUkyjlV/zw/+pv5azc+4M0wNk5WPg65y
	 EzIYVxL4J0jBQgT3e2UYd4ORvQ9TZxIIoyfGfxdzBD9b8JUTDMR+KjPlhMz+0y3ZcjHvi
	 LHKLIIEa2c6WzE/HOpHgvzfLWPfM1bFV3cyI5X7rEnq+17cBpcB5+tfupV85ECvEtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7111606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 93D1D68D0D; Thu, 10 Dec 2026 15:43:59 +0100 (CET)
Date: Thu, 10 Dec 2026 15:43:59 +0100
From: Christoph Hellwig <hch@lst.de>
To: shao.mingyin@zte.com.cn
Cc: kbusch@kernel.org, axboe@kernel.dk, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] nvmet: bound the reservation report to the host
 transfer length
Message-ID: <20261210144359.GB5839@lst.de>
References: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn> <20261210200453902y8qtWwzwhuGZMgJhLgjdl@zte.com.cn>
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
In-Reply-To: <20261210200453902y8qtWwzwhuGZMgJhLgjdl@zte.com.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

