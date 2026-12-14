Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231158;
	b=Vroa7XKN5/BXcxj32E46SzmlVXqgxB7EeouICl3oxA3cCvHaBeakbKn1O3ul7PhvIon3
	 D2R4OU+qJZh224TMF1oCQWga65/goHR2LPHJi2YFnoTrtTpryWiJu0PWTDWFlA+2Es0uW
	 LtI2tuqz8gjywLwI9AV2ew7zGQmPVS8r3Xfdy8Q3AkqjjSdZR6G7/X1h2dBJrL6Y0K3b/
	 J2BPXntc6MwPm+V7VKg5ZzVEaVs+RvFYou3opAuO55vgyyxPZKGZTOhemCEjmhIKmrkwC
	 QgCyKySJuPimtoK88KDEflqYpxrasY7sy6OBdsFziXPL2BP2Emq12YDYsQPfnxLrqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231158;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=D5mr7SVdcm2b0wr+HA/M/afYUu0448ww53yeE6LD4KE=;
	b=BQATwbhObShzS3sE11n8KlqxMRiNfB49LSXeAyoCvku3PJbLbJfciZRD6C6vu3E47giQ
	 v8SOy66VnF3cDgrkXsbvwzxaWtnjsbY2LDKG2V3yzVMo8gF9Bgf9yCSM4zSMI4fgjSujM
	 y9pqDxXOKKKuBfFU/STcSuXquKxqZq/VbgTl5dMa9vnRG+z5uQawyU+pmfHXlSuffUlYE
	 gqf35laq/LrSuEKlP4+XkvtWRJP95p0sOG0HIq56Z399cZCRlJu4p5pX+SJ+JczrzAUzt
	 QBcvNCftW/+bZlt62SC6jmvaza6awLifR/bXhCckYAewanXCapIpqRd4ueoIh+qFiuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78478606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78478606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 581CC68BEB; Mon, 14 Dec 2026 07:52:33 +0100 (CET)
Date: Mon, 14 Dec 2026 07:52:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: "Amin, Mostafa" <Mostafa.Amin@windriver.com>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Armen Baloyan <armenx.baloyan@intel.com>,
	Ming Lin <ming.l@ssi.samsung.com>,
	Jay Freyensee <james.p.freyensee@intel.com>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com" <syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com>
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show()
 to avoid deadlock
Message-ID: <20261214065233.GA7694@lst.de>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com> <20261208092513.GA2267@lst.de> <SJ2PR11MB830044771C9CDA041221E75E9D532@SJ2PR11MB8300.namprd11.prod.outlook.com>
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
In-Reply-To: <SJ2PR11MB830044771C9CDA041221E75E9D532@SJ2PR11MB8300.namprd11.prod.outlook.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 09:57:10PM +0000, Amin, Mostafa wrote:
>     The only standalone reason to still drop nvmf_dev_mutex in
>     nvmf_dev_show() is avoiding reader stalls on /dev/nvme-fabrics: right
>     now a plain O_RDONLY read(/dev/nvme-fabrics) (e.g. libnvme probing
>     opt_tokens[]) blocks behind any concurrent slow or timing-out
>     nvmf_create_ctrl() connect holding nvmf_dev_mutex (in a quick test with
>     a 3s stalled NVMe/TCP ICResp, read(/dev/nvme-fabrics) stalled for
>     3008 ms on v7.4-rc5 vs 0.11 ms without nvmf_dev_mutex in
>     nvmf_dev_show()).
> 
>     Would you prefer to drop this patch and let the IMA fix resolve the
>     syzbot report, or would you like a v2 reframed strictly around not
>     blocking /dev/nvme-fabrics readers on slow connects (dropping the IMA
>     deadlock framing and Cc: stable)?

Yes, please drop the current patch.  If nvme-cli ever runs into problems
due to stalling, which can look into simpler locking changes.
