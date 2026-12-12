Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061923;
	b=nllnkRN5vlbpVMTwGDj9lLU7bEQEDfdDJ8zxLcD2k32Lkh7NNVvrSl9G2EawwbDR8/jS
	 q8j1QHnoRBesb8g1MzRUCq7S+XdebEe3JkItPIK/qtlhg5qP1s0kjRbhXHTqdtRbrpFC/
	 KWzuNE2Yl/INeRENSPMw8F+xXN9PvqcAdtlVn3keguMaRshxkiFBnnOdSsCTfvtL50wUw
	 VwxRZSvSncdFSnDN352dnQDxQABl1C9aDE8bPyv9sKxKv81C5sA+ljLItJGcHwYT75+XS
	 YtABFysUiS4m16Tr6ECTMzUAhDKM67Cg6cj3dk17zSgFSous1cbn6wHGJp+BtghD4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061923;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=F23RC8gGMMPEion87z70/vxL5/c2aOI454oC3iOX34c=;
	b=aUY0hKsjJ1+a9HYVpGUGVE/xs4Oe5xVkoX6aW3bteYahqQA/SjJ+c4rar1pxABp8KREt
	 HQR5uKZ2kYEv+/nKxz2e+2A3RrGnKmAH2ASEbYiCcRl865pV1gCVVbu6/7zHArCVigt4M
	 YHz07b15Ejjro6jrqncSvNa/q+NNzubWy3fkBGMvjRpapiIOepc+ThcdJg/ihE+h7XIXh
	 p+N8HnzKR5wUH2zaq7QzVm57GrpepUAoYW/WqUen+kD6wtkNH7njN8bvbJIN5bJ2IulVe
	 NUpEHKjp92qRrKNm1NE0TaPZgxpA2/HUQ07wQzpgvzoZLvkvq0doB1vYW33kZsbuvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxRksEpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9783606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxRksEpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8BE1F00936;
	Sat, 12 Dec 2026 07:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061922;
	bh=F23RC8gGMMPEion87z70/vxL5/c2aOI454oC3iOX34c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kxRksEpjuAhLnF+mAVbTuSxObPbMkhw+8nT4v47KL8JqgD/bXiJYexyi7krDyBt8H
	 747oTtM6kw208P1eS75EceFGJu8o5hY+ERFtUIrvGGctsZaYofQWidGqWb+0eogdsz
	 m/ecbx5p9bJp5giFTwLXBNYAEqjlPgILC3HaABnfxAWru7OSAKFgKiqaJ5OsDwHF1n
	 a4SmG3x2aB8vLKCdFOXqUcF1XI0+6FapHrDCudrzpUQQ2+qd5olSwH1iBQyhykzmFy
	 ObPaypIG27sXXqD5om5a7p7CYbTeFoJlt91rKIS4DPR55Q/6txvII5ugo/2DEFo21K
	 U8ITUmo+cdLeA==
Message-ID: <31eafe38-4950-4da7-9b60-33861d6c6845@kernel.org>
Date: Sat, 12 Dec 2026 08:51:57 +0100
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
Subject: Re: [PATCH] macintosh: macio_asic: fix macio_add_one_device()
 kernel-doc
To: Thorsten Blum <blum@kernel.org>, Rosen Penev <rosenp@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, open list <linux-kernel@vger.kernel.org>
References: <20261004234025.524281-1-rosenp@gmail.com>
 <axvhm9HUXIvQF4_5@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axvhm9HUXIvQF4_5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 11/12/2026 à 12:42, Thorsten Blum a écrit :
> On Sun, Oct 04, 2026 at 04:40:25PM -0700, Rosen Penev wrote:
>> The kernel-doc comment for macio_add_one_device() does not describe
>> @parent and @parent_res or the return value, and describes @in_bay as
>> a flag although it is the media-bay device the new device sits in.
>>
>> Document the missing parameters and the return value, and correct the
>> @in_bay description.
>>
>> Assisted-by: LLM
>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
>> ---
>>   drivers/macintosh/macio_asic.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> Reviewed-by: Thorsten Blum <blum@kernel.org>
> 
> If applied, the earlier version of this patch can be marked as
> superseded in Patchwork:

Thanks for spotting this.

Regardless of application, I set it to superseeded. We only keep latest 
version in Patchwork.

Christophe
