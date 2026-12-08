Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721991;
	b=PhdEzt/VXINm7m40vuEw/uNrpRA2GV2MILbWQp9Mx3zio19XPNitq1ZZCAD+uCPumW15
	 A35ySjeywS7CEocqm2YNI04wS9TIiDo9pH5WCjbMrHSeVHXRQIL6u1OJDKDrfE9lwrROS
	 GKEtBnUyX18+3PEemgGhOM8CFHr0Cg52ixAsM2SeAT70qt1EpvLCdqvoA6sigNNijnsGH
	 SN1tK0l8JfwGSBJT81fzuUJURewu3LM8Dzpfams5ULwW+2f/7SBzgO7MHsW+2Ak0h7DkB
	 +Oln3+ekBKB6Qul0DFCHwlAF/dflgWktRJ69gXtjvxBW4l84/EzPMTcr5BlNyp1ivUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721991;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=otG04C4GeWlHoRn3vCm6LKbTGFZFpRN5YG6oyPgtXmk=;
	b=bP8LfFhLawyNPzK3W/MuVJF6VieZgkkRM9bHGu3r2ONLuclwjBcibfSPfCb1bCt9uFsp
	 5oySqIvTND+sEy00m/47dIWIBZk91A4JxQPUmG9m4oHvrT5FtaPhxPIGizOZYp0szD3sU
	 Tkiw+wWE4+ODPOpUdaxbR+88tsqX5c229jovtRQQLo9CUY7pn81hsFBFfpc+8mj4ICzHs
	 53tZnr5CPkvG5I/itF+nX9Axfc9Sqg1cTMXIj68czbd8s8n8eJMNJI5w21uWCZcm7KduU
	 I6lSnTCdlUnMOFTAACI1GgBZR94u16jsS6vO8N9+ZLWzbMIqRp43RZUE95KVFPPwMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786E0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 24F2A68CFE; Tue,  8 Dec 2026 10:26:28 +0100 (CET)
Date: Tue, 8 Dec 2026 10:26:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: linux-nvme@lists.infradead.org, hare@kernel.org, hch@lst.de,
	sagi@grimberg.me, kch@nvidia.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND 0/2] nvmet-auth: fix use-after-free and
 out-of-bounds read across queues
Message-ID: <20261208092627.GB2267@lst.de>
References: <20261205004816.2017-1-ihopenre@gmail.com>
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
In-Reply-To: <20261205004816.2017-1-ihopenre@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Thanks for the resend!  Please take a look at the Sashiko warnings,
which look correct to me:

https://sashiko.dev/#/patchset/20261205004816.2017-1-ihopenre%40gmail.com
