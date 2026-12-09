Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860476;
	b=GeJh3PLtBfygylvja9C5U46F7QpN/4hIU+pbL2m2jrxS/QSFID2cmkfEkFgktnRTKifR
	 08zR8CAwAhImhStJVUSXlmJA+uX4Cn5OXVyNhNcARmO7onVzJb6/GA2eFOWTsjwQLqXcJ
	 +v4RLquvfxK+xNgZxrJz4Dbaql+uGGvmuoRqqqx8eHHQDdZ1NkLX6PF/QlpSbZ5f9yOXA
	 8TGGjUAgLZAKIWTaTv8am8o3tRQAQVHp/yxxmMRZtVnsHPIcLsC2r5wPsQSPoHjHRnr3B
	 LO963IkMCK6Cf9OPdLQXiJJ8K/g+ScKhKCMeyRyVzqfx77912hHWB8jYTAeunpt+ESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860476;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4ES/7Z+GW1GtFZCxv000jDiVP4XzX15UJ7ikGuwjiR8=;
	b=E7pcq9JqtC/qm149TTl84myGMxso48ydvsIs0Mh0vPz4+mbtcrGwIGhx25W/3ZmtrbKB
	 bmOd6+KXY2SciD9HeHrEJ0UuS1ddoby0J4HJKVn6Za71MBbmQdd/toIofxIbYDz67tesU
	 zTZx2gksXsZHQqim/LsvgqIrrr4s0aSQtzHnvfdVg1tdpDvzFsalhtSYOj2hsd+DLY4M1
	 7GOJ3rxPB2X3n/kQNK3POJzkjLzJpULpDv8rLUzcetcA+0oJvWs2SHVDT4mB+Emrs4ivV
	 ns8H3kL0jX2EWY7j8mzUfrjgTqaK8JPZahZbY6ddS2XWOvi+7wIkqGmWDKoTyr4840A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=eSmdeAR1;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE46606A31A;
	Wed,  9 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=eSmdeAR1
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 6979553401E9;
	Thu, 10 Dec 2026 00:54:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1796860473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4ES/7Z+GW1GtFZCxv000jDiVP4XzX15UJ7ikGuwjiR8=;
	b=eSmdeAR10FiInlLWqWBSNykS3byfV4i2tVgexVhBScXHa/NmGI2rgvJriFbxvumgQE82HY
	zVBzW0JIDeXHMFKkW8Aatzsqf4S+9M9AJy9p/mlKz+rU2IeOFBkDW+jGWzpYgymlO75HSV
	LkTEsEXBXjmjnstp4ybx7uzg5XDI80Q=
Message-ID: <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
Date: Thu, 10 Dec 2026 00:54:33 +0100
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
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on
 WCN3990
To: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Conn O'Griofa <connogriofa@gmail.com>, Jeff Johnson <jjohnson@kernel.org>,
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com>
 <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com>
 <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
 <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 12:23, Nagashima, Shunsuke wrote:
> Hi David,
> 
> On Tue, Dec 8, 2026 at 6:13 PM David Heidelberg wrote:
>> Your patchset is applied on sdm845-next [1], in meantime I tested
>> Pixel 3, SHIFT 6MQ, OnePlus 6 / 6T. I guess we can assume it's safe
>> to enable across the sdm845 grade HW.
>>
>> [1] https://codeberg.org/sdm845/linux
> 
> Thank you for testing on all four phones.
> 
> As in [2], I withdrew this patch (1/3): as Loic suggested, the PMF fix
> goes into firmware-5.bin as the mfp-support bit instead, and the
> qcm2290 file is on the ath10k list [3]. v2 of 2/3 and 3/3 will not
> include 1/3, so once sdm845-next moves to v2, PMF needs the bit.
> 
> For the shared hw1.0 firmware-5.bin, Loic asked for a test with
> WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [4].
> So, a few questions:
> 
> - Which WLAN.HL firmware does each phone run? dmesg shows it in the
>    "qmi fw_version ... fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL..."
>    line.

I can confirm WPA2/WPA3 working well with:

# OnePlus 6
qmi fw_version 0x20028032 fw_build_timestamp 2021-10-05 01:59 fw_build_id 
QC_IMAGE_VERSION_STRING=WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1.435283.1.441421.1
# SHIFT 6MQ
qmi fw_version 0x2009856b fw_build_timestamp 2018-07-19 12:28 fw_build_id 
QC_IMAGE_VERSION_STRING=WLAN.HL.2.0-01387-QCAHLSWMTPLZ-1
# Pixel 3
qmi fw_version 0x2233020e fw_build_timestamp 2021-07-06 17:44 fw_build_id 
QC_IMAGE_VERSION_STRING=WLAN.HL.2.2.3-00526-QCAHLSWMTPLZ-1

Didn't do the mfp firmware-5 mod yet, but generally the code now goes mfp path 
with this patch, so I would assume it's good.

I did the testing with mfp firmware on one of these phones and effect seemed to 
be same.

David

> - sdm845-next carries 1/3, so I guess PMF was on through the driver
>    flag. Or did the phones also load a firmware-5.bin with the bit
>    ("mfp" in the dmesg features line)?
> - WHENCE links the SHIFT axolotl wlanmdsp to 01387. If your SHIFT 6MQ
>    runs it, could you test the shared file with the bit, on a kernel
>    without 1/3? Steps 1, 3 and 4 of my test procedure [5] apply, with
>    ath10k/WCN3990/hw1.0/firmware-5.bin in place of the qcm2290 file.
>    The file is your 4 November change with the stock timestamp kept:
> 
>      ath10k-fwencoder --modify --timestamp=1539237028 \
>          --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
>          firmware-5.bin
> 
>    md5sum 7218bcced78fedb354472ea6c6510539. With the stock file, dmesg
>    shows (crc32 b3d4b790):
> 
>      features wowlan,mgmt-tx-by-reference,non-bmi
> 
>    and with this file (crc32 eda01cc5):
> 
>      features wowlan,mfp,mgmt-tx-by-reference,non-bmi
> 
> [2] https://lists.infradead.org/pipermail/ath10k/2026-November/017439.html
> [3] https://lists.infradead.org/pipermail/ath10k/2026-November/017492.html
> [4] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
> [5] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html
> 
> I worked this out with Claude (AI), and AI helped me write the English.
> 
> Thanks,
> Shunsuke Nagashima

