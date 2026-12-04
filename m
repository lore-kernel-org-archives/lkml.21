Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.195
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388137;
	b=RkHwYrAvgDY2W8bkpeqIEM+YQ/FnKHVQL9YmBiO0G0fEOF2V3ROBZLmXZSkm24+sH2St
	 edIYjlgTd45Ct/h7w2EI5lVm9azX4bvHURC2mocWTnZZoQkJLUEYmSxjrV1FsoEt5WUyD
	 m2KraIWioExS80xILcM1sgNK43pfF7zU+1uzMyKb2AWZzH/yyjbc747zBI01tPX0kGVin
	 +sEEa9hOKA59nGfbSCF7cVeRgEAKAQcFsa5YS1x67jNbLKcPPh0Uf0YSxOuTVMIoRw1ug
	 8pZBvU2/TUmm/wfUTHCZIbbNEgk2Imvv3DbpzIG4rBecIj8RCHtmeb468l2VhO+5c6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Umx6LylxXouu0M9C7C1q+KwhZw8O2yf8FdsoDxlGY5A=;
	b=WWpfU8alkWGBJ5usdvXFtODo04jAjifc//4CVSH7+TR9rGdeVg1w5H0LB4U1i7L0TKgU
	 qDSYvG0ZV135PZYL9BBs2RTpZTu10dcu3aqKznV/J8M8u0ksCilZTtbbWTuIru6DFm5uW
	 ztlQPTWlMZ7Fgry5clFpqJeGWfSInlnOGV68X7bPc1d0yMl2pOjZcCfKjlRwEX/tCdz20
	 hzLmM3UON2GIaGB2ZlRi+d6aZNJY5Zvdtsj+QRfYD5MBE0hJdxiwheoRe3M5hxFYRLndV
	 CI1giAnbBC9b6vapU9RDCxLY+wE9ebarC/9taX8TRO3su/jM5/Zde8o9j7fq/J8eq5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/BfMT8w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.195
Received: from mail-qk2-f3.google.com (mail-qk2-f3.google.com [74.125.230.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00000606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00000606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/BfMT8w
Received: by mail-qk2-f3.google.com with SMTP id af79cd13be357-93f21bc9a5eso58903885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796388136; cv=none;
        d=google.com; s=arc-20260327;
        b=cVIuuIONfQy3orNlav43+zCsHpOAMX0BK4Dc6Zmx+Hs/U9mOIyp54tsplb/RgSXAFX
         uuOt4poqi72je3pokvprWeZ7CrqwergpGT2bawVnzbYM4N9KZu/Nl+rjDdJpe2nq3Osy
         XwQf3UkKY4aYKdYMUiq+ul93/+6W/KzPmWM7/0gLOlPgjwdEvT2UEC5lbKCy/8mHMR1i
         sR7WzVD7O194Kg1abZ5jk6KNBXS+5XqQUjAsvDzfqs8K6mHEIKspigGQKzMS+ysSa7aD
         xCjO8rD1WvIgPryzN6xCTfGAIvni6a4sLWlCc5KfF1Ifpfu3VydVJN8IEk3NgR7w5OQi
         wQjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Umx6LylxXouu0M9C7C1q+KwhZw8O2yf8FdsoDxlGY5A=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=jg86SqnRls+rRyBdEWmafUVIFikKUFxofugA08SmBzA6L8gABEVNb8liEqUOL2ECVE
         uZQ0Z71iPvKeN2qiE+GONQGssjohZKh3StyMhrhvz2lIymnhJqb+lsT/TLs3DG23Zeos
         zEUTi2+62/Uq+gtnh5F4Gfy0kJFfxu3OrzRnNlJ7EPpjPTMBsiup/Mwd+3z8k+HnJbmQ
         2s2sO73zZ/3bjY9Imz1gfTNKdmfdkXlIhC2I2nPoFBKgMZm/nRtESwvIMW0dstNTYSZW
         afUYMTXm1yr5PbsRRn7fW6+JXhm7buPzvUpD2AawRfZwl2jASoacm6832SnHcooss5/E
         qmIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388136; x=1796992936; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Umx6LylxXouu0M9C7C1q+KwhZw8O2yf8FdsoDxlGY5A=;
        b=J/BfMT8wDljUw0w/csvAVTQ0eYP3r3hCNHzUK4detJklhAchEJAwVGpCZ5dYPT4RO3
         e+aerVXjt4kuc1HK930fFjj7AhA5fDRFaUdtuHosAe2PWogGeEwLBFjORh3F1eRPljN3
         gYsvsexSamqdF/XLPihLzVR9UGDtstf7Wp1Rect9VxCTLdjA3J/AuK/lrQfltvwPSoMV
         d5WVr5J1gjJmyuXg1NtPYkcpzJrn1eunLnuUKwct4V59YinGif7PjAcDBGy3lrVOmGyZ
         DSxoyDVPXxHRcNbp1aaXmBRSFp0gJp2WCU9ZiVPjAszeXLy9fI6mqwZNYyZYOyNdO6uR
         aNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388136; x=1796992936;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Umx6LylxXouu0M9C7C1q+KwhZw8O2yf8FdsoDxlGY5A=;
        b=gBk9zRx3QbrLMtLJO20ABAVN5zY7hm7WbJFpm9hqmx3NcGacqQQN6b0ZddLqD1DTsP
         bhFTOe04U6yInFAM4BLMrXYMPJ2VxkZ82cGnW39cbqyN0xkY3ENSHjjWWsNzMN/49Crk
         Ga1JRiVTLX8ixhatdiVanSXftGln6jen5PGPTRVrxemQt985phUrhjMSiWZgS20G0dWG
         d035/ICmx81a+rNDV9PhnmYxo8J1eSRkxtUGVscFCkFRkCO4aAsaGMKxvLpnsmZ3OAbQ
         R32DBaoS38Mywzcw0Put0tfWkX4o7NkZEVvL4SXy134nIJdV6ovq7L14sVbYaIo07ixu
         V+RQ==
X-Gm-Message-State: APuU4Z+eF1M+v/a0ZeEE/MaO2wbxOuJ2J8dcVNjoaC957ru1Ls6u+DeM
	grUkFNKy7AVPmMQDFhhl1aIJU/oEtF4L0LBlU51EmhKzlnd6i/ATnqKpAvlpI4UklTt7bIR2ttT
	K1SBmZ6juuowMV4zOxqGUV0HVbAAyZOXtiK2OwR4=
X-Gm-Gg: AZFdTZczum88I0Xnt9rJdeD0kPl6P/hyY+LVFOmTcakiDyoyfBTi/Hn/tMOhZ6nRN1K
	grTnU4oVeuGfQs/oNZ05d6mXw+pm+udHaNFYYvCbSXrbDQssKP3EYyXO4UI89dKtYO9AL8TsUYr
	c+vzx5spHlKe6cRTzl3REg3ghz6AjDVw1TZ8tgIfx5Wlv7YSwqIiixBtxniOrOjT5Weo1phOZ8q
	Swki8ZyaO3dQJiCZbJ3wnXPVka6XpywQF+JgzaSnY5XO05FWb/hjgubsRR8wachMyonmVuc2fWh
	EBeqJB7O+hHZWKMBQmKiWiyPMd5aGOKWQWwAPJuBaAOAB0EIzxkOr8Rr4TY08lPpegPuS7h8StA
	HoD99J52AKHcpCp7dVAaZQlckartaOA/aSem2nLGCxqieBFWI1Gmjl3GUVbtLKuD/4AF+rBgMgE
	QoKqoxnWAUrFb37CTM4XI8d4/S2zM=
X-Received: by 2002:a05:620a:1a21:b0:93e:c12c:fbc4 with SMTP id
 af79cd13be357-94a82f449a1mr264587785a.81.1796388135932; Fri, 04 Dec 2026
 04:42:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Amit Choudhary <amitchoudhary0523@gmail.com>
Date: Fri, 4 Dec 2026 18:12:04 +0530
X-Gm-Features: Aa3M54rsYus1tnXZLolmcMLb1UvsD1wdQY_SKClF8QzkNMaS0bpy6DrFLUJh33M
Message-ID: <CAFf+5zhWfA5AZ8+6RYm9Q_MZ_t95-CCocth9XG1th8mmBdSArA@mail.gmail.com>
Subject: Bash scripts to take incremental backups of your file and compare the
 current version of a file with the latest backed up version of the same file.
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

--------------------------------------------------------------------------------
Bash scripts to take incremental backups of your file and
compare the current version of a file with the latest
backed up version of the same file.
--------------------------------------------------------------------------------

-------------------
mybackup.sh
-------------------

#!/bin/bash

backup_dir=~/backups

date=`date "+%Y-%m-%d-%H-%M-%S"`

set -x

cp $1 $backup_dir/$1.$date

-------------------------------------------------------------------
compare_file_with_lastest_backed_up_version.sh
-------------------------------------------------------------------

#!/bin/bash

backup_dir=~/backups

ls -tr -1 $backup_dir/$1.*

last=`ls -tr -1 $backup_dir/$1.* | tail -n 1`

echo

set -x

diff -u $last $1

{ retval="$?"; } 2>/dev/null

{ set +x; } 2>/dev/null

if [ "$retval" -eq "0" ]; then
    echo
    echo -n "Files are SAME: The current file and the latest backed up version"
    echo " of the same file are SAME."
    echo
fi

if [ "$retval" -eq "1" ]; then
    echo
    echo -n "Files are DIFFERENT: The current file and the latest backed up"
    echo " version of the same file are DIFFERENT."
    echo
fi

if [ "$retval" -eq "2" ]; then
    echo
    echo "ERROR: Some ERROR happened. Please ignore all output."
    echo
fi

--------------------------------------------------------------------------------
