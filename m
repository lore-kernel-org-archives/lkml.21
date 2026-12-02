Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196038;
	b=fF7gDdMCp/xMXhTVS1QyjyU8s+pJLz/6CsybDjMmPicqr9K/F6YURk1Ppw0uztPlKTzl
	 aOS+r+GdhMGukGFEsKI8ttnNxb81s+AHvSf9IqC1L0vbSzbYpIeA64grrdCMi/pyk10l9
	 OPAxBj/Kh5yCoV7QTjPe8r/jEUfXk+2OeQZ5kVtrqglWPwl2MQNQmu1fjiiV6Vj7s5aO2
	 SSQ2Kb5fY90Js2SF9ltPHYh0SCo7RdcIR0rXFQbsdBB/pnAEeP911jdhezKxEqURmQ0f1
	 7QG/8/3KJLambcUkx/nA16gxUcils6/mwLpYDZA5fSIBdB2NhqAVGMGmwwldABBvXqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=U67hAuRE4awBxVm+OZ8F8r+/Sv16eqeJ6F5Pg9PYssI=;
	b=1tklXv4vlhMDgkBSojgcsT8pjbF+5EwxJjMotpm1qQGbPg16vV3jRDLm/4jF86gw6cLM
	 yV1klvOIUgoL0+obHxPZodMDGHeRidK4NCiEhITIjj+KVIEw76YuKk//zrSDmjNTSKJKw
	 A5kelWDhI48KX/6K6pQcHYfxq3YlaJrTrM4bEC9qlW32bIDzY7waaA7A1NPtctpUDqwwI
	 bn4OHq23sseKSqmTjNgVLJpLK5Ft5XY2t7KtI7xRXzVATizBQOrRyoqgGCMQeXf2t1xma
	 HCRtc2hm4eqop536Hux4K0ecaBwzEWIv80YX8KKvTkkI4GXPjMHXyM5xviZgj1f7iww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUe9rqPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.134
Received: from mail-qv2-f6.google.com (mail-qv2-f6.google.com [74.125.230.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E4D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUe9rqPi
Received: by mail-qv2-f6.google.com with SMTP id 6a1803df08f44-921049de529so67158196d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:20:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196037; cv=none;
        d=google.com; s=arc-20260327;
        b=J5EIwknsVeMENkK3a90keafzMnK9f+6t4jYnYygzmqtep2iXSov/vF3h8nrVrJEOpn
         tmM6+HwYlwT+JehppP8XWUi+IuIxiyUs3i/8m3MKlH1WXfY5I1SGayyTrBcbJVhGDUFG
         6/i9bvQMFMEyVuVnXIxK4WwOHLTOEQkLQGYa9nKbDuvs/49KrKyJ0DpiAB2GCuNbNuA5
         TQt/DDx1jMmR05jCE8X1rv/ASLZLxCDUscPBtjYQVOIwuqgnooptGMBTsmZc9S+IqteH
         mxZTMmsFqatKqSl19IbFRfY08TffirgFeBzP5oZuPhJEM79viLI71J5C6P0JCFQVRxnN
         5YwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=U67hAuRE4awBxVm+OZ8F8r+/Sv16eqeJ6F5Pg9PYssI=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=TIM8Hleg7PrD2jY/Mn03EjBBUPEOCBCxGKf98nc67h1840ysd7LvcLUw2t4rnnTc99
         zf5cIWxCtJSZo3eYX96Stel2p2/5jKmMrcIMzP0nOnC+E2CkF3oBpjQzO5V8Jj0BAALs
         OF5y/CmvjTWopLhPD6Onk5/79ECwn0DqMBTmGZNNl5xlR+L0M1MXf6qzhFXa/5wezWKD
         kKoMlTPhql7iJp10wQtvGofEJRcH6mZZtFriPEjXQRHi01lN+r1BTfOZBC2CuQRxFRT9
         r7uFXs4a1T/Hz14u1YmmMhdf1l6sgtgHpbGWLy9SSjX6L706EAbJtllLXR7sr7YUWqDc
         OhCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196037; x=1796800837; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U67hAuRE4awBxVm+OZ8F8r+/Sv16eqeJ6F5Pg9PYssI=;
        b=UUe9rqPi63sHfrcB7jTxgS7t+2vpcXICDDkgS4ZTd7S4N52hVCIw4pBAwqgqQb+Hwx
         vqddF0Kv0ecoEEetjbiaIYdaYscELEvwAEJ09N50/lXopnFSwH82OGsQNiIN4ZBeyJJ0
         lis8/W5SGlwe4tkwYNHwnlUsB57rTKsn8zM4QyyaQEaqI2udAH04oKacrCINXF/g3n2Q
         JSiOpOlx+CE3TccgZHSLQRiPBpG8Rwfa+83wREOQV73HEobUFiJow4rXQsOqE+YLeIgr
         2phOXV8ht5KaM1xxeB82BU/oSJKZPTdckPC03bpVbvE5U6LC9ORuD0i+3JKroo7IS0Tr
         ycWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196037; x=1796800837;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U67hAuRE4awBxVm+OZ8F8r+/Sv16eqeJ6F5Pg9PYssI=;
        b=CQNYerbNuLGNdfYDtT6ioqFuVznTL/AWy/tsWkSXbdU4fX6NuOiB2a1mXVlJ/SfM2q
         WShDp4GOIjog9zP3NCZ5K6qE3+5h3q7PxrT1r1JB0GB2TTBF7/0IhT3bDxzAhXSA14fs
         cbf4ouEghy2zUa83+JbVhcHlDwWzNHQNX1W+9PPqagtlXpbYwuqYxvbwUF/qao6+6csn
         t9AyOnjwjb4ES+GvK/ZE/sHX8XJ5eNWlkR5d9JHLsUeNJcredj6wcOp33zhDKCADz4zo
         33N0tgXzcyZ6y+lL1AuYgttCvYXR2fNx3DoplTv7Q16P/4GZCi+NrxcC9CZA47hHxHki
         QTiQ==
X-Gm-Message-State: APuU4Z8a1qVneuRD700wswSBugYFXaw/URC5xWPD9DjLNkMXukZ5XhDE
	FOAEWwKEludakiJsYRbNuyUqJq4RrhjHbbo+0LicM8irjFWPDkoUltR0G0NQ6mK2K18KcCN/zDv
	D8zm7kex842Cp24tOtN3uKmlADz3rZmprok1nCv0=
X-Gm-Gg: AZFdTZc0rB7RLDvXdG3AqBiMO/mD3f50cSuCVu7BwMsYfeDtvGmStbMjpF1BkdWg/SJ
	gheMBQ3OZ4TaYgsIqHwPUqGU2YX7mHE1/LNRnj2mdxghKEiBGvp3ixhgp9tbuJlRB8sS836/gn1
	z75mYx+WaqIDPk5eWv7UF8fPAH58HDRcGR9x4ENpS0uGDMIIaTMrXJENiIKsJfa9eaANTrM2+tl
	1Lxvlv51HiP+Y7o/6UvlJLOAyf0mbeHEjz11MnGyjg2rnyZB+AxbGXh1Q4T9SGzFb01UAnxIUVa
	0t9T1sSNZlFEXWT+rcR/C7fDrhlJPr8XYRqYnvJgN5/5BLF+vtjB0IaqOou+0uJlKHrKa75nzKt
	Ud8e4ON7Q6QQ3VKMEsEDEE9kwZVP1vWCJ9mCjDSoZMy93Q45FeBZTJkHC3/ovKjZMvVrAAjI2hV
	+3LxF3o0lWvbqAHF61/WI9Ms8AsVgGLD0rCmnQZaMB+SFmSw==
X-Received: by 2002:a05:6214:4197:b0:91e:9b17:2be9 with SMTP id
 6a1803df08f44-92134a8c2cemr702189836d6.36.1796196036943; Tue, 01 Dec 2026
 23:20:36 -0800 (PST)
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
Date: Wed, 2 Dec 2026 12:50:24 +0530
X-Gm-Features: Aa3M54r6IbazWXH6wyNhY4WX7xpsJHew_4wWfgli3fehUjGoPcmaP7EpqC2HgIc
Message-ID: <CAFf+5zhV=X8ERcw01eGKPm9NLa7CDvpFt2oOSAR3UyC3+zPsGQ@mail.gmail.com>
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

retval="$?"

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
