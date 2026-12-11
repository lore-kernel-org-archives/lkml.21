Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001238;
	b=mxYPJc3Ls5oMBH9Mpz5ENsn0VSB9UrGpMfWvlPhV434PSHK9jNkr7MveUjFLsXm3yVW0
	 8FISU74V2SQH6zv767BwRoHTmhtRr2K9WnC65pi4u09esnAPpdoFp52RXoJRZENcurR4+
	 LGEydVH+yb95rN1XY9uoowz66uzpmKXAQOoqjU2Y2aO0Zdq9QukILougbsPswweLkDTyS
	 ikEqbp9mofLQSHGi94cQbbfTA8qgb6wOyar7GrFyPxFTQWvq9EDRsgKvWaxsB6Ki9OVSm
	 jxCTJCSWRH7jfYIDAuwUR5R62bd4m7sel242zA2Fr/yl1PjV4pb37Ex9BSSyZCcvOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001238;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=xqsjv4UBazNGQXa4iihZP6K1LiK4nHi1Rz/IUzerQGU=;
	b=Hzb+qgP0DEwoj0oBRivYVwCoqPjZr4spgBvq9jwAD68ExHAJqYRLikwDw4V2nCLLp3Co
	 RSygEEGPNWlRXbq+L0Z1N3nVCCJUCtBHdPVjcdT4qRqVW/QeZkAC9Jvpat4Jp6dqus8S6
	 t2uuh4B/CaqB4wZtMelgLgKRr+QtBwGBSDXJ2pWHzx4e4zUH1HYjQmfp2enqTfxu9UqaE
	 WMavD6WTkL+Xd+KH/U3nbPLwpLbG+3D8QL/3zbv8VOnTeI/aHNgJQx1SEh5tl1xRgV57E
	 f1Jybemk9/9oRItAc3Jtc6f7JAPAnkz/sqDQhIe8NkVKoKP6uz383W5pccqsHVFMmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrDt1M3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466B8606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrDt1M3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991151F0156E;
	Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001238;
	bh=xqsjv4UBazNGQXa4iihZP6K1LiK4nHi1Rz/IUzerQGU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MrDt1M3qTbKlT+AvB1yoEId00uR9kRxtSHwadmer/DD6yIM7t2I9BfdOhmBg0NzRY
	 sg1syvtig6PNpxAXpcEA4l0SjckejTHFeD3MDzpRILNhhJmDMcdNGRtLaSrRKmyVLg
	 K0Jd+mrUICEhf0wMjAYsFy+bOdoCf9UkTsrLfnxhuUpb9UsqSAMkEt5KJwoKmo+utb
	 2v7YAJJuFDfdbbdn1FQfyFlMrSj1hpKlU0OW4tokibG3M76i1+GXmOe8yqqDY3ddSp
	 Mnqc9nBmsHCQL4DewfEDtgNR3vUIFINxJbWzMUWKCUs4w/+yNnvLyziMWSzxJq4Wk+
	 2qPmCjK307R/w==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id C1AB6198003A;
	Fri, 11 Dec 2026 10:00:35 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Fri, 11 Dec 2026 10:00:35 -0500
X-ME-Sender: <xms:EhAca_j1WJTZeXhcOLitQrTu5ro3t4hx0I0vDmMa5EFjJ8127ZsQLA>
    <xme:EhAca21eDMPIEmFbEPoJtnJOeNRMhJB_D_WeHICxAWuC4Qli3a_s-SZieUYY9tsPQ
    htxFyzxc9kH9Ywl-1d4YVcAscJEslTkIScpNteACyf6vq0vzHSXfWw>
X-ME-Proxy-Cause: dmFkZTEPit/QfpdWjWxcGlrTnnwzljnEVKlRxK16U4jT8KNZs1YMzU8qg/usg8TU4qLuhV
    HgkVVMxALT/N2/l4+qPgpDtbhJ4nECQToxDMrFZxi/D0An6FvyyN08Pz9oVoF6C48AdTBF
    kaAHziSCVtx+8RZzGfajN9oE3siqOSQt72eLd9Yn9f3m1eUDMYCi0FAGcUW4hiX7VK+79Y
    l0rhRdBtJn8eGWnkGB9OReCISI1DeIXDWsozvw03ARur5gxz0mlMfKcSgskWQPYkOGkCEZ
    8iuOMzceJ8Ld96E9XwrkXxf6dnT5R9QALv93hC+j80/P3FIMMQtpTuRKlAOwUgQhMp2DII
    BFrXbGPpLG0fmblneFGSN25q75CRvuc2n7OnHTUYd1JgoBkbn1QIzMvJ50i2+0wBmDZqrN
    qOKX1oBJCaoJRQD0OGbi9bcWdr9gAlGcReLEEB5GBpndj0AzDJsYjLwQ4shr/PW4egjweS
    My/w+4JyHEOEEOAaOMuyiH1Fcq97AyiDmxybp0Oq/7zEtkU7TZQ//aeqHLxLrhlvEWuY+3
    og5njOLjqJjJWGm+1IgXoEBYlPG8nn7RXLsi3XAiyu86ZxfFPnacal+2TCEdJ1eWJpsd9a
    sMzw++kwiYZJbtpUMbz4/0s8L1oqecQG3U/Uju7jrYSab8pOWVddVtvJ6jKQ
X-ME-Proxy: <xmx:ExAca7GPoLz5covfykQvZLSxYt9RlWtRuPtHADxHfKeCslUXLkp68w>
    <xmx:ExAca_X00Okd6qAB0S4QwLhUOU9Q8hZ2F0Wpqp62SbU5eiKkgifUHw>
    <xmx:ExAcayJ40v-R7r3l7LJLEXYr9GdFUig3Qjz-1btjLRHTWoeinvreog>
    <xmx:ExAca3_AAxn-LnGZv0EnMb4pzPsW1JKVlZXkaxdfkYkrT_YxhhxqfQ>
    <xmx:ExAca9JF4EkAW-FybvPWUmgJPwSngCaNnxUhSB2jZlpes2wgZDmaJL9E>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C48192F8005B; Fri, 11 Dec 2026 10:00:34 -0500 (EST)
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
Date: Fri, 11 Dec 2026 15:59:54 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <48e11577-c5df-4b18-a34b-6ce02fb6069d@app.fastmail.com>
In-Reply-To: <axvjCb8zW73qAqNt@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
 <axvjCb8zW73qAqNt@alpha.franken.de>
Subject: Re: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize
 KLTYPE_PBRICK_XBOW
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 12:48, Thomas Bogendoerfer wrote:
> On Mon, Dec 07, 2026 at 12:39:26PM +0100, Imre Kaloz wrote:
>> An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
>> rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
>> xbow_probe() found no board record and never set up the crossbar. Fall
>> back to the brick type when the midplane lookup misses, and warn when
>> neither matches.
>> 
>> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>> ---
>>  arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
>>  1 file changed, 13 insertions(+), 2 deletions(-)
>> 
>> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
>> index 5519eeb3f339..0d47e361d943 100644
>> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
>> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
>> @@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
>>  	 * need to probe xbow
>>  	 */
>>  	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
>> -	if (!brd)
>> -		return -ENODEV;
>
> did you miss to include my suggested change or have you found a corner
> case, where it doesn't work ?

I missed it, sorry. I'll send a v4 of just this patch using your suggestion, and thanks for applying the rest.


Thanks,
Imre
