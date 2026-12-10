Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934338;
	b=PnzIyvg2iNm9v+NZoMPLoVGrJA71lrs4vOuv87DFySx39h4a2zMC8gnzrx3cXF4AQKFV
	 vW686+qAyghe4cG3g5C0tLuu+TdHk+f17AGEUi7iZTKS8JAQB1bea4rmIsJ/oaMrLVP2j
	 YgHKOssTHj1HXCF8w1111pBXpJN4Xzj4ClWQNU/xCKDgrIN0aeMq6oor5UeYWjc1y6r6v
	 L043o0x1zeqS6qDPeyqdz9Pfx07lgpKMrjNJi/ldcOgpD486Ct9ixB2k/oAyaAdbTljoZ
	 NduMUB+BOSjLBs4mtdjLFwDMnb9239avKkfU3bgsizDTQlS/hCZuhQ5a6fcllxmHGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934338;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wEnQUAf6xxO0ih1H0vE7PzaBraG2UBSM9d6hneUmN5w=;
	b=EqR0pKnzOY7e5QpLMeiQwPO0m/hpnI0g99RYPdLVWJd8yr/pIMxb+s8fL9LT+aFWVjrV
	 dKSsMFyz2nw/nTHEwQHx3ihdBpsdc9h7KxIz7WUU6lCi94V9qJOJ3eKQq9IUdJjQBhZMx
	 PE2MOGllODX4AWuveyE+mYiPhcgcjMDfJYmjKu4n8LoR3C9GutfD8vS7WqeGIVmZTDD9V
	 YoD9iMFXGkv73lFSpiGx+bVZ5BeyXgsuJLPiZ5CxOrZwDXhFjD26RUsXPGoxXTAnWN/VC
	 h6VDsS/Ff3++VG/TgUjXsZ8xwoqmHJEmnXZYATuj7NiGxrkU38dxKkbcNlrNYg3kyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnubXSM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3FA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnubXSM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D6A1F0092B;
	Thu, 10 Dec 2026 20:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934338;
	bh=wEnQUAf6xxO0ih1H0vE7PzaBraG2UBSM9d6hneUmN5w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=XnubXSM9ePvZ8ieBhu+IMhqszwLwfCSfEG022DnzHAPiGyRI+fhvPAzcqvcLIqpuf
	 AEs1ocCCLqmUFRr74HHlg6+pwQvVw1Qw2RSjj1jNeBs2U2CDxjJ1Msjtfn8zz2xoUe
	 IRhWqY1d36ukTW+QntHJZaCSv6NMCO3xTFemiQVr6q5q9PeZAfKyXkkk+iImfFMwbK
	 /k48PkYck3qKmcPot32Yk56br2opJR04H37Qor3G/K6tFGC9BUvmikImujlQGDI+9k
	 ARNKPnmKtROnNaRSPVPElwr+N7LxEkVe8eKzR6O7FqcYxUN995AAYvUsU93eY21x9d
	 9zM/qB5DgjTdg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 83C92780043;
	Thu, 10 Dec 2026 15:25:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 15:25:37 -0500
X-ME-Sender: <xms:wQoba3xlvWTOIWWkHMw1loOduzpKTS2zVT_bsw3QT03NWArYYuFD_Q>
    <xme:wQoba6FxsP9rPi9wMTURe7z9xqwfVUzIAo88Gi4WOQfYflMtdk09Euvipl5AIso1K
    _AUH3ltZR1VVOHkQ-pQaIWm5dRCPFEVd0Stqc8-EWNTaAebkbH5O5B3>
X-ME-Proxy-Cause: dmFkZTEmO+Etn6zLIP3gnUtbHU8SHMNTFtJh30N7Cp7Kgs7Arhz3B+JY2lJJ/e/e8MewDp
    rrSqlgz6W8kM3KVA5sudPeO/Q1befRBqyxLom2ZSyr46bbrdUmiyDXCDMCzs27tVWcU1Bs
    uJcXKBb5gQDxCv2hHcpOUSQC9Q8V0Df15EcMKiQuzPU7nxsO/mXfPep1dxhLn65BaPNK+l
    lBi3QPhYGBZtZ4ERDuc6MzxrfnMmq9EOq9jwjwIctogPF1m4TKMbb6ORQyYSQEcUpTHDHT
    30pqk4Kq48eRLpLH62xjXqG/gY+wcl7fRcAuiOT6WLYChpO3gwDPjbJkow2aejvp67bpIR
    EUcZRldQXpf3DvfqGtoQwjUZpZU5a9UED+bhK3g78jxcFUM/qfsEubdYTFIIBjvpkPOcQD
    dcwblxlETBbnZbj2jRCbmB+MBhldBkYn64D0jxxji3wAz9GwafKLwAPUEUM1zXeDxY5z80
    tOldW0VltsM2qD93kpBSGWuoL0LeQzU8hvw9677vZ9P/78iPsIWkFiFRvS31wuvWfyz8mf
    dXmnqerHFpSbIhR7KNi3zTH7dZvl2lsKYqnMSesodAura8PyHHGtoMKjaqd1rDlhUzwMSu
    pPzxNORstTKd7Tcb43BZHRQPWeie6FXqLQaLhFMOU7H+AKWMFbmRPgJiM/Zw
X-ME-Proxy: <xmx:wQobazfrEUV00vN-2hwV-L4_pJtKtAothBr6yjp-JoFfZbYZkGMonw>
    <xmx:wQoba_MHq-Pk_Ubuqbp2h3SvHSnxzn45A15IJoFexfqgNODEZw8DrQ>
    <xmx:wQoba3Uduzodp77-hVHIg6RuiiCYV3uva2vewx-7NOQgyvAI10D2pQ>
    <xmx:wQoba3y5cH7ZH4jhohp-gxsTEZGDrc-goVSwi8C7bp0pXRz3EJVlwQ>
    <xmx:wQoba-8jbyweXbZ6p0KRTkdidb-5fAkXA-lHMl5qMi9S43NvK1-79jxC>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 48313F6008B; Thu, 10 Dec 2026 15:25:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhJsTuRoKwKR
Date: Thu, 10 Dec 2026 15:25:17 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: "Joerg Roedel" <joro@8bytes.org>, "Vasant Hegde" <vasant.hegde@amd.com>,
 iommu@lists.linux.dev,
 "Suravee Suthikulpanit" <suravee.suthikulpanit@amd.com>,
 "Alex Deucher" <alexander.deucher@amd.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
Message-Id: <1796933048.1.46616.0@kernel.org>
In-Reply-To: <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
References: <20261210190452.31717-1-mason@kernel.org>
 <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 2:43 PM, Mario Limonciello wrote:
>> +static bool is_apu_gpu(struct pci_dev *pdev)
>> +{
>> +	switch (pdev->device) {
>> +	case 0x3000 ... 0x743f:
>> +	case 0x9400 ... 0x95ff:
>
> Where did this range come from?  Even if it's true today (I'm not sure),
> I would worry it might not be true in the future.

It's from the PCI ID tables in radeon and amdgpu, but your ROM BAR
check is better.

The bots couldn't find a real card without a ROM BAR, but the
FirePro S7150 does have virtual functions (1002:692f), and a VF has no
ROM BAR?  It looks like this would cover them in your patch:

-	if (gpu_has_rom_bar(pdev))
+	if (pdev->is_virtfn || gpu_has_rom_bar(pdev))
 		return false;

That's untested, but hopefully it makes sense.

-chris
