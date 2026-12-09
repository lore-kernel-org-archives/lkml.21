Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815450;
	b=isaO7VL3WLYU/ffLxf3ihfvviuYn6p4GBRw0pHmg1HtAox0qKxQTcIJtuWvzDgvDLlYN
	 LD6TNGEPCr8UsjWqG/jTber0CgzgLMa/MDQ6c446iguU8EVdXUOUbVm+utF1NvBXuZ9mA
	 OQClvwVqgOixz2NsoEAqtvP9R88EhxUCtxHkUjGoVHhscVJPrDK5TeSIb6qtuXzjlmg5C
	 FoLLp0nkAx1P6CkWpVQ+Av5e0idYO5phOA7788h293zUxUpqqHyo0EY+4zehygOrPMEYD
	 UiKiVUVDZY1wv6Bx/mkz851LAu1pilZzl2oD49Ei2pVpu5nwjS084P9FN/OCKSFL2Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
	b=wu6P4+WduslwveuGKJuAjlZR28ZdvUs2ijaNf0p7ydmuv3V3/p4Pzle1w+AEzFgr3zSh
	 31zAkkAyoTDMWyWmBD3GIUAEvplsKwZRGkHD4nXb8TcLcovZW3fVd/iCMRW2Zr/9gKwcW
	 6SGDQuc0DkaHkbObTmji8/h1q7DMzO/5W+Dr6RZblPuTY35QdjQpua+8UOIhlVg+4Z8HN
	 XEVpYSoDZhHEYcMV170TnNXqS3Vh0RoWnbdidOIJisBMS0/1iC3m1cWYUDrP1CnJnubgP
	 Vcr9XQ0HBpulEOTTz4khxlqas2d5b6qu3TmWbq1o1xDni2b9XDmb1yeasIhpvKDXMlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=IzMUBfkB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985EF606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985EF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=IzMUBfkB
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552751333so112369466b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:24:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815448; cv=none;
        d=google.com; s=arc-20260327;
        b=Bf+P7TtR1VpYUFY9odDKosMEdV/Vr5y5g7H8+4Mx2DFqPhEU0Yy3Ea3wouuIBsxqpt
         r7O3ReG3sToyAqFVs3dvg8BytxpuyqvHlf67zF44C+U6d3sRdzY0TTLgffxofZzuH0Z+
         w+i4msZoVHAdrpzsy41wKvSY3Q3UMoctGNqrng5TkHqdNNTGWNRaEiYGa3XEK3AuDRMS
         14r8JsEAMmUWk4iMeaqJsFIC1pa6giYWWcN1dQyhuqbl6OEM8Kq8+deyEltC77LIzWs4
         64DJwkY8HkC6I0NeFbUsE23sDAxrpahIbcEUd5/75DomKeRW/QYGKu9WTC5SMoWrjcyu
         djHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        fh=aMGc/yr1fZwXKJqDJEA0on8eQqAleW2PJH2Hzv16TVI=;
        b=ZcX09LezQCa9Kop8MO/ULFpuYvosUP8If/31xxabEqlnnk5GK2j1iBHnopKRcCRz8e
         5dO6dFxpadFAQJ3o45avIQO/RJb+lD67R27TbuIteyiyxZalgIEO2O5aUCFXz0Dg0C3V
         4gwIqlqbgs3qOdCoS9HEBf/qb0mHkTIAchwVhxvWawJ1WIb6LKrplHORvybnirKrFXFm
         Jyz6Pwyg5LF8KeEBCHigsmp/0Lx6SOtWZZwdXhWerXmV2+rmGRPpi1wwO1X3VXYTaZtF
         JWjtVTOQ5OmpGojltytBGRiSyuQHJ487/xDC/sTcVeoLTP1GSGe1B59eDMBqxnpuahB/
         eJrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815448; x=1797420248; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=IzMUBfkBkmIS6/7z2X7Yafz8jR5zXyGMgr2GPEYFSBGkT6/iN+TU2aHC4HbgD48Bxm
         dyGTQm0DzihiyfCv6+SaQdepY6LA2TJf4saXHEg4jWitR71ja/Z/CtsTls4t4N2tYoUp
         DgGOrsAwLA8lMQ76iYySTAEACAiIHEOQPufo4SRn4/SXBGKgEoer1PeTCHEc6xKwz0Nf
         iuSqfRcw9fkzPyDySInZdXgYJneC+J4jF56OzyNc0r5hu81ABx0mry1B815MicmRFGEE
         e9be00g2reEmQVeqV+WCg4R7sUDEiY2VMEFzeB+HjFSRKATpYB+k5MnaJ9qaQ1fHTaNj
         IpXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815448; x=1797420248;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cQ5y+Y58EMz8g9wxh21KuZ2YbEgwLhyz3lDu/ihXVoU=;
        b=Na2kdAIZfdsv52OVbm/zvoL+zQoWzCoqQxlKlDnZnPWBcCCSE0P4lOjlQEBI4LmyEB
         uR93zuQ/zZNnCVVWgXyIu5SMQbwQf/Yjw4nVFANlmlDRpbN6j32jI9AaoA6TzgOuukvJ
         a0VUMfdZn8ZrFOxZN5F17DXjoEa4dF0fGOPJl7WwM7I3HGjgO+PUK4pj9lZATdJaNh3L
         eA9q1C2GSEWecEyj419gV/g3Vrlwniiqi9U6Og3FLjxzvtOMhExbrRRtS72MLALSI04o
         t9amcTqctYKBCet1l+e/VvtdXdWNWCOf/LR0DKl530W3oqq9w5/gFj4e0iB3isepxu1J
         xZzA==
X-Forwarded-Encrypted: i=1; AL+hErFYsOwl99SsVO+RLdHmKR88xUqeghVdbuofuCO/KnsLtfAH9kMemMkJkgtTretULHjUbVnpGq6TgaXj3IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyEx5wXs+5ilj2y1Oh9O9GklTwVVorSR1cwQOCdmSu3g8Tgnub
	YyTfHxM5lUsvd8Xr/6U9SU4cFuzVAgJKHCEbMLQ9C+1Q4Obb6zlZouIE5hDChb90jsXxVM4qpGL
	rb4+b1qent8ctja/WLMwFBCsIfmWQua2iZ4OHj5hy
X-Gm-Gg: AZFdTZfJoVfIzk53DIsFRANTcUBH3i/wtrrtthy2qIuxmxKsk1t5Ta+4XymhUC1LOK1
	EKPpcIe7hePkz8/H3/C6nSbEwcI8fjdJBuzs23sSKQ6oGYR9gMhAcb6nMGE9GNq7mIQAiB69Hsn
	/psWUYqOJRWTTulY862WUp0aQDAB21dbBB+2+DlZYk0m6K2Ku6/dVpkXNVzlSuPvLXgzMAmA0Hs
	k5V1UIjyJKlYW+07Gq7gwcnXr4hTU6TDTrgVMjIuohfIKX17i2P+ayfC8ekY9iOnVtVQ0o9puTT
	ITzGp2Q1pYrEjrVqPxZVOvLYpnMSUTNdHv8ZPSo8iK2jCRIyoQ0gFsE68tnq6nRCwgEVSuP9mkN
	kLKZtNV30+HrNVnNMMkNu4KPVbAMHlXcGLbujE/Qsrzpb8+r3mGvV+mDaQxIgWzFI+4RXnWwkM3
	GyC8wE74QnrvdsM13ddxlbUz3MDQvb29urMqk7CwYr157SOXtcWdDadA==
X-Received: by 2002:a17:906:9949:b0:c55:53cc:a873 with SMTP id
 a640c23a62f3a-c55965f799emr138285366b.38.1796815447707; Wed, 09 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
In-Reply-To: <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:23:39 +0900
X-Gm-Features: Aa3M54qBhFDtUF56hTUDCkbIL5-IBZpZ7-L9JJVNj4cZTIyaUQkhIqkGDM-PuG0
Message-ID: <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: David Heidelberg <david@ixit.cz>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Tue, Dec 8, 2026 at 6:13 PM David Heidelberg wrote:
> Your patchset is applied on sdm845-next [1], in meantime I tested
> Pixel 3, SHIFT 6MQ, OnePlus 6 / 6T. I guess we can assume it's safe
> to enable across the sdm845 grade HW.
>
> [1] https://codeberg.org/sdm845/linux

Thank you for testing on all four phones.

As in [2], I withdrew this patch (1/3): as Loic suggested, the PMF fix
goes into firmware-5.bin as the mfp-support bit instead, and the
qcm2290 file is on the ath10k list [3]. v2 of 2/3 and 3/3 will not
include 1/3, so once sdm845-next moves to v2, PMF needs the bit.

For the shared hw1.0 firmware-5.bin, Loic asked for a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [4].
So, a few questions:

- Which WLAN.HL firmware does each phone run? dmesg shows it in the
  "qmi fw_version ... fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL..."
  line.
- sdm845-next carries 1/3, so I guess PMF was on through the driver
  flag. Or did the phones also load a firmware-5.bin with the bit
  ("mfp" in the dmesg features line)?
- WHENCE links the SHIFT axolotl wlanmdsp to 01387. If your SHIFT 6MQ
  runs it, could you test the shared file with the bit, on a kernel
  without 1/3? Steps 1, 3 and 4 of my test procedure [5] apply, with
  ath10k/WCN3990/hw1.0/firmware-5.bin in place of the qcm2290 file.
  The file is your 4 November change with the stock timestamp kept:

    ath10k-fwencoder --modify --timestamp=1539237028 \
        --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
        firmware-5.bin

  md5sum 7218bcced78fedb354472ea6c6510539. With the stock file, dmesg
  shows (crc32 b3d4b790):

    features wowlan,mgmt-tx-by-reference,non-bmi

  and with this file (crc32 eda01cc5):

    features wowlan,mfp,mgmt-tx-by-reference,non-bmi

[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017439.html
[3] https://lists.infradead.org/pipermail/ath10k/2026-November/017492.html
[4] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[5] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
