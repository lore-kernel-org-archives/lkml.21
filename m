Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391505;
	b=vawojroNq5G0gG+wtcdrGU8oj7JxUfnVF40NujCnkO/cnarkeGQvZVPoQ5FZHY98HtZp
	 icHgDbRK6nlTEmJXAIWzRyxaS+TpXUkBTGADmh/psiCfNtAWZ1Y53+jNVlslATKKC+L4P
	 ljGw61mgSTcIDwPFlZJcw3COoriH/NENtdBm3oE3alV8fxeUx1nrlCxKcjZ5HlTyVkXCB
	 ASrcpu2PrYrGLi6D61jn+RQK0CQpfkufgVkAYbDho0KL/iUIIE/LdyJRIzR/UtpL/uWJt
	 GeZdbyZ2x88fW1omnBn8g+/1Q9ydnPCFxOQPp8PzA2/9qftli//I3J56Tm+FQhpcsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391505;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=b+/QZCymE+hHtEzAkpL/gNqsi5AsmJ+dQwfunKv9TG0=;
	b=LCljLRwvl7uEx5E2FE9g/AnVIoyfkqCn2zqhrTtLWoosBp4vBH1kZL+Y3gE7S/Gkd8CI
	 2l675d/HhqTcBX/jPd7ZOjqvRnv2yDaxuP4w/mQSH5V+X1PrOyrVAL21ONBCUdqCYIb9S
	 Rw+NVenJRT6k/QTIfeBLau30I2f40JKXMsdwnLYEoWNFvNa9roJh7kIVpmGBl4kfgq0Tn
	 fwiHJSo4wJQyC/ILZ9bfG4IQMDbyZNXV5vfqdrt1WIdacAGfcW/UskEpnqvzbCFl9cyaZ
	 Ke7h79gV40QCQon2QTiQrCCvQeW3M/io+EUvZ5TqNZ3Ar0YQzdIXzvIOznspfbaJrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=BW0dRSZj;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ADC606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ADC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=BW0dRSZj
DKIM-Signature: a=rsa-sha256; b=BW0dRSZjcdjgXgO9SY0AXxPAGarJSjhE96GBEIcI4vPZ52C41x/6kcyMZ4/6SDr0MJRQek4/KeaVSwBMKTztOvn5BCHue+uwfuFevZxUVIydfAQ3qO/PJLpWtj2s+D/muSkeJQqdBOixVqGncfVlFIevLxNwpFAFG0K69/rQLnW3l4Pr84tk/ahi6B3RAah0e8j3YP3nhdDcNLbDclrFLis0PGvDTrEFRLUax5UeRCbhgcFq4siGSQXPPkplyvPb02pR2TjoVi7oRN3OHpslVn23MMQ6pyF/mSN5PRmVo4Q2/dxCgdK7sbr27Qbx0FUGrOcsLeveltgO6dSTznKYOw==; s=purelymail1; d=purelymail.com; v=1; bh=1rvMl70vs1C2msUML7bBihImtzBNRotk4kC/gwF4vOc=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1262002121;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 13:38:00 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xZTU7-00000009MCA-0GiB;
	Fri, 04 Dec 2026 14:37:59 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <robh@kernel.org>,  <krzk+dt@kernel.org>,  <conor+dt@kernel.org>,
  <michal.simek@amd.com>,  <arnd@arndb.de>,  <gregkh@linuxfoundation.org>,
  <Aravind.Thokala@amd.com>,  <devicetree@vger.kernel.org>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-kernel@vger.kernel.org>,
  <git@amd.com>
Subject: Re: [PATCH 1/2] char: xilinx_hwicap: remove the driver
In-Reply-To: <20261201101002.336643-2-radhey.shyam.pandey@amd.com> (Radhey
	Shyam Pandey's message of "Tue, 1 Dec 2026 15:40:01 +0530")
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
	<20261201101002.336643-2-radhey.shyam.pandey@amd.com>
Date: Fri, 04 Dec 2026 14:37:59 +0100
Message-ID: <874ictkvyg.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Radhey" == Radhey Shyam Pandey <radhey.shyam.pandey@amd.com> writes:

 > The Xilinx HWICAP driver provides access to the Internal Configuration
 > Access Port of Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs through the
 > opb_hwicap and xps_hwicap soft IP cores.

 > These IP cores rely on Xilinx Platform Studio (XPS) and the ISE Design
 > Suite, both of which were discontinued by Xilinx years ago. Furthermore,
 > modern AMD toolchains (Vivado Design Suite and Vitis) provide no support
 > for the legacy OPB and PLB (Processor Local Bus) architectures used by
 > these cores. As a result, no new hardware designs can be built using
 > this IP.

 > Nothing in the upstream tree carries the "xlnx,opb-hwicap-1.00.b" or
 > "xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
 > MICROBLAZE, so it has had no users outside those discontinued designs.

 > Given the complete obsolescence of the supporting hardware development
 > tools and the lack of upstream users, remove the dead driver.

 > Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

Makes sense.

Acked-by: Peter Korsgaard <peter@korsgaard.com>

-- 
Bye, Peter Korsgaard
