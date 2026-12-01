Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140577;
	b=zLmnAqj8ZLJGfS5p34kgtoqQHWacWODNpgxxZ9/pU+vhXBLIQg1uhyaLgE3/mArafgMX
	 PkEAvfvo26qmczl+DYkGE0Jq8tNY5gOeuas0iLHFyexjv9ZeFxA+yAxgsiPai8GJ52N8A
	 Ff8fWhwrv2XFWRz3OPRYkdtT8HkyASpgJgaKdY900FOXtOiCakPfIqD0WgtY2tbYSNwxJ
	 CywK99NQThNY57VD0JaMHWlrcK6B+LfoyLFhAy/Vwtqm4/n9WcBJGUIdkuIgVIS5Iy9Jg
	 dAphednrLAedIuTfvadNK/SYDzIuzFk7XwKULERwTAdlpAfmBfNuRJE3vowQe4SxoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140577;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=VrAIGbXEE6EfQAfMjhMQH5cBJ0gdWx2HrZtbewMz6Bg=;
	b=3pbhEm8n1QsPaYK6f/+R/+7jA0qXbf0euQ4L3ZQyftc3EYCBr8mH/7YZ+2Dl0GRLy4n3
	 qa3uKi/njtxpM3RUqEABtDTQ6dcvZ7OHLuzpw5LUXQ1pfLrrK/ElI2rqIvrc8e6DadH5O
	 XmBVEjxtE07LbZTbAvQv2svxnqBc4Xzp6lO/syOap1kiRxodvIGjtG4q12HmJIQJZQyYP
	 pR1kwp5bTixU11MVSNcG9EgY8dCQAb8ZLeTLbnDf8bApTkv69CiJv4vC9p88VYReSao96
	 e6XgG1Y/qpgRKa6z2chqJI8CfQycvZqPHAQ7MjPs9FisxQb07pIU8sZ+IBDQn5fei7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=J1szxxZz;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F9E606A31A;
	Tue,  1 Dec 2026 15:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=J1szxxZz
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 93ACD1D09;
	Tue,  1 Dec 2026 15:56:49 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=J1szxxZz;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id BF5392114;
	Tue,  1 Dec 2026 15:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1796140568;
	bh=VrAIGbXEE6EfQAfMjhMQH5cBJ0gdWx2HrZtbewMz6Bg=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=J1szxxZz4VTS5pwJp1KoSyaDE69DL7qDR/vlvd8lKDcUjp4i2Ti+X9yG5wmqsF+7H
	 +ejoNTu9XT1cux83SKLXavYXTCZIYXr6lQFn4QJ5njtIgTKwdfRpOL4D5XmyWibrpC
	 qQ875q3vKW0DGN7wkyeMOizQkwIm741WxbO+eoCQ=
Received: from [192.168.95.128] (172.30.20.179) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Tue, 1 Dec 2026 18:56:07 +0300
Message-ID: <94c90b7e-f83b-4fe2-b994-5fe18f0d791e@paragon-software.com>
Date: Tue, 1 Dec 2026 16:56:06 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing signoff in the ntfs3 tree
To: Mark Brown <broonie@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-next@vger.kernel.org>
References: <awmTLWPbE1LXJJJp@sirena.org.uk>
 <fa83c834-52a7-4266-91dd-76abe4a2ebbe@sirena.org.uk>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <fa83c834-52a7-4266-91dd-76abe4a2ebbe@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 11/30/26 20:43, Mark Brown wrote:

> On Fri, Nov 27, 2026 at 02:26:53PM +0000, Mark Brown wrote:
>> Commit
>>
>>    bb27f0622d946 ("fs/ntfs3: refresh iomap before writeback submission")
>>
>> is missing a Signed-off-by from its author
> This issue is still present today.

Thanks for pointing it out, fixed it.

