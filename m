Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883183;
	b=UQhc8zC3+gMkpVOjskYuwHdMMbMNTDPhHLGqYRpBjzM0SgE52ldV0JifXej5JT2MNaBo
	 KYDfkMw4kB2QhodIocV4aKRDPl4j9+SahIvUUb7sGegIURD/aUq0wbfW2ojUx6nXYDdUT
	 6iscW/cLO32LrtJ04heSp2NhYqo5k+qiMhs4jla5COOC7uqOq7SIXkFR5Gxw9qsK6XB0d
	 dbp96sDOERSajgYy3Y3I2gb9EudIQfhyyW8RgHxklayRMV0HjM/0LHlDl4i6DAEkXIuJd
	 GIf1wX1IGT+GCjFemGbvBxtjJ5a8oF7L43rhqXukygUUC967CqPzwb2VBiQcu6KQH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883183;
	h=DMARC-Filter:Received:X-ICL-RepId:mail-alias-created-date:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=ShfXgEg85EiJWusE5Yx1gr0USEfB98+97XvXgdq4sxI=;
	b=jwGyeIE6xJ4ThsfjJR6/ZK5sJWyz0N9tKuTgq2dCrUtGA4gJKjBfFYPOhbkt+xBTPyRO
	 F0Alg/lfHT/h1hCSL4ur3KHdQHuMPfTH2cNlJ6XbQWZDU8IbNNGL9GthbXdaq/lHCCFe9
	 6iKE6d/I48iqrIcdwU2EgnnkL8MkcvsZ2DaQ+BtxStBjj90/Q/55p+xVqVU79/bR53GRE
	 XNrEVRsCWbjHXK1AJfqHFFxSi+vYhNK1ziOqFsT6O/YQPGF3EcgNsEfh/Vypi2XXK6Wo9
	 FuSGUKQ5UJpSaQnzRe+9TCwsnq4A2M3V9i8WcAyA7l5kKEq1zXPnrD7A6Jy9lI1IDqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tali.vision;
	spf=pass smtp.mailfrom=tali.vision;
	arc=none smtp.remote-ip=57.103.86.138
Received: from outbound.qs.icloud.com (qs-2005a-snip4-7.eps.apple.com [57.103.86.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56C7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tali.vision
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tali.vision
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-0 (Postfix) with ESMTPS id AA86430000BF;
	Thu, 10 Dec 2026 06:12:56 +0000 (UTC)
X-ICL-RepId: 01a25e95-5c22-7f62-a912-00dd201b8670
mail-alias-created-date: 1792277757822
Received: from smtpclient.apple (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-0 (Postfix) with ESMTPSA id 81E2D300011D;
	Thu, 10 Dec 2026 06:12:51 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.4\))
Subject: Re: [PATCH] x86/mm/doc: Restore M TB notation as favoured over EB
From: tdm@tali.vision
In-Reply-To: <20261017234326.51302-1-tdm@tali.vision>
Date: Thu, 10 Dec 2026 17:12:37 +1100
Cc: "H. Peter Anvin" <hpa@zytor.com>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <A4DFDC6C-F5DD-4D7C-B1BD-FAA1581E971D@tali.vision>
References: <20261017234326.51302-1-tdm@tali.vision>
To: Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org,
 Jonathan Corbet <corbet@lwn.net>
X-Mailer: Apple Mail (2.3826.700.81.1.4)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNCBTYWx0ZWRfXztS2LcuNwEix
 NTvR27Ht1e8oRWJ0W8vzZ48WhmQUqm8TGpGbZfuOkfGeGzZCGOwyx/Yzjo/O0mzvvYL0j4yn5FT
 Ow5dnrtFVUp1QKGPcrLcAPpxl0blFNSQZzJZWvKAMws8Dv8Nb5dLLMyPeHhm42sEBKDgInl36gL
 KQ0zP9sqIvqN/zngC/JePUuv1UwGKA8dsZqOjk9O3vxZvt0HydK2wokUpNWrayuoxF2yOGDE7aD
 qP1L6AvxGMSUeWIU/j3Rm7GyhKGypisrxjQcfaEO+W1dbwToVYLOoBGpEK1KYz658YVbGyKUVH9
 8BsjVeVVGoXcocoOf55aqgUBEWGhdQPu53+btHbF7vJMGT9LB414OaOkcWYclM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNCBTYWx0ZWRfXwNlQ+yzuP/hB
 gYE5Qpe7kkGcbRMvrvk0dUKDGgVHu2pY4XaGyJRsupfQmuS72rwR2ZKJJ3IsF2IX9itMO9lrdsA
 9yQK1gKXm6Y9UhNQhUupcuR4VgIRbF0=
X-Proofpoint-ORIG-GUID: xtsG-GwD24GDJgO2Q43geex6DRnO7UnY
X-Authority-Info-Out: v=2.4 cv=OpraWC/t c=1 sm=1 tr=0 ts=6b1a42ea
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=y_sQRuLYfanAyLy2Fkar:22 a=CZ_EBsphvA9rPTfqhXIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: xtsG-GwD24GDJgO2Q43geex6DRnO7UnY
X-JNJ: AAAAAAABCv2sGWi6HfeSM3VcpUas+aShECQc1T1WbBxKZA1nbO1+Jn5IroFrzBskQWMTWE
 8Bl62xNiMRJoyYe0tawhENT8Hee0sf/IOpzAPNOQ/5V820jD57waPDpOaFVdf5uori5nGO
 ZMa5fv6B2MozYwDHioTSeLRlFx7x3H0Y30QXYLsX2/4pLfUagSkwdDselAdodTStDV7guO
 kJlGsO0ce5ja+nFnQSKMPLLslIF2gkf4TEGV4yTCqeFmOGESKgo5XTZWth94SdIANog82P
 oPimVcKgMA2LeTsRfSgoJw2a51+kbXNrfrTrTw75z/87RjitHaoGe2zU4Oijm3PEQSTXfo
 YF8/OYBcZfg0zDlhLWpNJRVbkKXV5jprxKcMgfiOk87FfcIpc5/JCQBlWynnaBuSyCz9wE
 VBme9DyzcffN3yThFIlVXAdd4NlRWL6ZTIBXmi/IxEnYzKqkbj3XYQVt9c/Rwm16P2JUhO
 Z5SAPAGtstVlLPOr9E9rvLoOoLOv8E27JM/7+Eq3XwSukQGtDFlvq3znpX8XKP8icpL1XK
 0iTLt7hf/dWjcSY2aFZoOc8J65t1E77DHqSfha/9rUtqd75gPjko/yJjCfXxU6vwzQt2Sm
 WI+tMAuoIBYuBHWrIk83UTj8o4OOvfGXVx3cRnRlNlXICT0+Ld1UNaH8WUaAMzawKnT+am
 04or312s4NlKEao8sNl+es1hpMfwfjlVYQWsER/hNevsveSLkgvO7kLjtVbIdynxvcToBm
 GUDXJUPmuRgo4rQVUbtP/5ffvFe5RUWhT0KRFYct5vqx+5GCOoHYcJuzUWkF1HAgyF6MBc
 Ys7xW4J8MdVaaMXeA/+nR+6wg7NiEL8e2nm2sBIHRCylKok2wWJMLJe+B0NbeiZaV9xbvY
 eErytNl0N2veIlbhZF5xzy0li907NaFqTXHkYBZE/jQCmGO8pOTW/IW1lchcZ9P8XAtDcR
 p98VWKuop1k7ZqhGmlCexn09Czmf1+BWDNq7E5sW/fzrtybzkL4mZ34HINHy+JMs2OGXYV
 prmIDbcM7RUuFdFJFNQ+tIpzRoabV/Au4LiLo+JVaTeglnsY/4DzlHbUadxmLtaV4aAeao
 PxI2okWsBzOSm3IvBvZ6hWL+1fc1koV/7HfYRlyFGxQAbZqxXN9+snaMcU3Wp2BxhB4U+J
 cqc3qCAyjY52TLxormBbds1L//TaZEhE9iFQ1pgBL8tJ2AzTie4wMdAuaXM9WNMp/dAC9f
 8ZtxjYPNxc2zAI8KVwLAjTQ2Yh2oIuKCj+N3TVS4poNPRW6Kh9p8YE37V2Ynh95OGcnNKG
 qP/j7UhyOeATQ+nvUmFAsp880Awo2lrwoe1wW5LExjFhZlh5mcdF+dtk53akQ/Ch6f91eM
 k53/kcsbcKncfWOlVUtkCuEjOdCljIiX9iMbhr/M4yXsv4IfUQ==

Hi all,

Just bumping this to see if the change is acceptable. I am happy to =
prepare the inverse (removing the notation disclaimer instead of =
bringing the doc in line with it) patch instead if that is preferred.

Cheers,
Tali=20

> On 18 Oct 2026, at 10:43=E2=80=AFam, Tali Vision <tdm@tali.vision> =
wrote:
>=20
> mm.rst currently contains a note about why the "16M TB" notation is
> favoured over "16 EB" notation. This notation is absent from the =
memory
> map as it was replaced by two "8 EB" sections, distinguishing between =
a
> 'user' and 'kernel' range in the 16 EB non-canonical memory hole.
>=20
> Restore the notation introduced in commit 32b89760ddf4 ("x86/mm/doc:
> Enhance the x86-64 virtual memory layout descriptions") and =
overwritten
> in commit 035c5e2143f3 ("x86/mm/doc: Add missing details in virtual
> memory layout"). Correct note about notation to use integer 8 instead =
of
> integer 16.
>=20
> Signed-off-by: Tali Vision <tdm@tali.vision>
> ---
> Documentation/arch/x86/x86_64/mm.rst | 16 ++++++++--------
> 1 file changed, 8 insertions(+), 8 deletions(-)
>=20
> diff --git a/Documentation/arch/x86/x86_64/mm.rst =
b/Documentation/arch/x86/x86_64/mm.rst
> index a6cf05d51bd8..66afcc2e595f 100644
> --- a/Documentation/arch/x86/x86_64/mm.rst
> +++ b/Documentation/arch/x86/x86_64/mm.rst
> @@ -19,8 +19,8 @@ Complete virtual memory map with 4-level page tables
>    Note that as we get closer to the top of the address space, the =
notation changes
>    from TB to GB and then MB/KB.
>=20
> - - "16M TB" might look weird at first sight, but it's an easier way =
to visualize size
> -   notation than "16 EB", which few will recognize at first sight as =
16 exabytes.
> + - "8M TB" might look weird at first sight, but it's an easier way to =
visualize size
> +   notation than "8 EB", which few will recognize at first sight as 8 =
exabytes.
>    It also shows it nicely how incredibly large 64-bit address space =
is.
>=20
> ::
> @@ -33,8 +33,8 @@ Complete virtual memory map with 4-level page tables
>    00007ffffffff000 | ~128    TB | 00007fffffffffff |    4 kB | ... =
guard hole
>   =
__________________|____________|__________________|_________|_____________=
______________________________________________
>                     |            |                  |         |
> -   0000800000000000 | +128    TB | 7fffffffffffffff |   ~8 EB | ... =
huge, almost 63 bits wide hole of non-canonical
> -                    |            |                  |         |     =
virtual memory addresses up to the -8 EB
> +   0000800000000000 | +128    TB | 7fffffffffffffff |  ~8M TB | ... =
huge, almost 63 bits wide hole of non-canonical
> +                    |            |                  |         |     =
virtual memory addresses up to the -8M TB
>                     |            |                  |         |     =
starting offset of kernel mappings.
>                     |            |                  |         |
>                     |            |                  |         | LAM =
relaxes canonicallity check allowing to create aliases
> @@ -44,7 +44,7 @@ Complete virtual memory map with 4-level page tables
>                                                               | =
Kernel-space virtual memory, shared between all processes:
>   =
__________________|____________|__________________|_________|_____________=
______________________________________________
>                     |            |                  |         |
> -   8000000000000000 |   -8    EB | ffff7fffffffffff |   ~8 EB | ... =
huge, almost 63 bits wide hole of non-canonical
> +   8000000000000000 |  -8M    TB | ffff7fffffffffff |  ~8M TB | ... =
huge, almost 63 bits wide hole of non-canonical
>                     |            |                  |         |     =
virtual memory addresses up to the -128 TB
>                     |            |                  |         |     =
starting offset of kernel mappings.
>                     |            |                  |         |
> @@ -104,8 +104,8 @@ Complete virtual memory map with 5-level page =
tables
>    00fffffffffff000 |  ~64    PB | 00ffffffffffffff |    4 kB | ... =
guard hole
>   =
__________________|____________|__________________|_________|_____________=
______________________________________________
>                     |            |                  |         |
> -   0100000000000000 |  +64    PB | 7fffffffffffffff |   ~8 EB | ... =
huge, almost 63 bits wide hole of non-canonical
> -                    |            |                  |         |     =
virtual memory addresses up to the -8EB TB
> +   0100000000000000 |  +64    PB | 7fffffffffffffff |  ~8M TB | ... =
huge, almost 63 bits wide hole of non-canonical
> +                    |            |                  |         |     =
virtual memory addresses up to the -8M TB
>                     |            |                  |         |     =
starting offset of kernel mappings.
>                     |            |                  |         |
>                     |            |                  |         | LAM =
relaxes canonicallity check allowing to create aliases
> @@ -114,7 +114,7 @@ Complete virtual memory map with 5-level page =
tables
>                                                               |
>                                                               | =
Kernel-space virtual memory, shared between all processes:
>   =
____________________________________________________________|_____________=
______________________________________________
> -   8000000000000000 |   -8    EB | feffffffffffffff |   ~8 EB | ... =
huge, almost 63 bits wide hole of non-canonical
> +   8000000000000000 |  -8M    TB | feffffffffffffff |  ~8M TB | ... =
huge, almost 63 bits wide hole of non-canonical
>                     |            |                  |         |     =
virtual memory addresses up to the -64 PB
>                     |            |                  |         |     =
starting offset of kernel mappings.
>                     |            |                  |         |
> --=20
> 2.39.5 (Apple Git-154)
>=20

