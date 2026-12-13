Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174309;
	b=NlTE6HbqMGJzRXb7uSInW9u9k+/dz+kzljj66KNM+zKugsdOm3PA9Ag6E/STJkgEzqO0
	 PJ0++QmB1PcB2w/9UzQ41m4Pqwfqh4dzRIDbIlnGSANEm5lyvAdCQT2gWXJ+Kpq6k7Bsm
	 mOtXyQIAcVJK7vMh1WJv/4sYJRWkLGacNJC4ffmLADlMc0jeZGctspDrALrQ1g3Pjhdbw
	 mBhTk/H1BaAEqaL9mmcLbi50SPdCmtxGr/ubF7zunMWNxQDXVOeR9TDFLeDjG3eN4VF62
	 MR70vvUmV+yTF/Onmtu5rvtoM7ksmExRc7vXZmUcUMNdY5MB3BGzyLn07MdPI9gPDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
	b=J9eZHI5+8F+zcjO0608gae+BAxQN5kjyMIILEBGavNF+kek9scskRz6iRAduGuCbk/RO
	 b50SEDQ3dUWpOfDDvzVc5QajbFWTsh81js8UeK/Hlrhq41F5D/HcgCZyhxzpeXcGQPxqs
	 vIYmSPdwlZl9VsHA7vXc+7tDMF8rTokzDQHTuHxfXM6EVybMysmlhGeKKFy0/uaVqE/cA
	 u6ydT91bwySdj2O/gAsEDt8EG+SmobZa0Y8UDk3PoD5xASTZYuShapVRvOV7PktXQcQA4
	 MHAyy8XEMOeRCNMpwtlBy6jgVJf9Ipy2cUZnbrwORnJz+sn8fAlVd2qcTj2795yANIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C8E606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1546975b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174308; x=1797779108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=wLwGaz46OOM6iL1Quf8+oN+BMekXcRUZsNhnEZ3H0GLTUKskW0ssSh2zG9+f3bgyOq
         UtHJJOIcz9b3lkZ7Brx4U0UgQGr2PpXhxuuvz7mGQlrQfS8bOEysCSoxnq2ii1Mnqavy
         q5SSilEU6JxotvjxEr9/vmO51BaeoxF4mPi6deDOY5OFs/pH/GoMHL0tTiJn03VPPXDM
         82EuEFb/vtKuq96n8A3W55qu6DkDDIm2jsbo1VLeqYLB6JvN+7Mg3bMp32p4eIXtCxHp
         uiI7vtrHjfqSMXsprmhYNcTg8eqLrnwuhWSGdNZ0wP//NKLHQOS0zEDqxDg3X04Ps2Hs
         6qiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174308; x=1797779108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=jH7Uwe64uq83QYN45QMiHar1A/eBISpJ2PTGKmzGHUqmIeLdL5CnZ0Olbz5uAxsadV
         JZ7E5dfbK/co2r/Y74rTcQa0FXfU6X4evHoZ3pPXHEbBHgT/q2fn+AbEEf4kRSbymCwn
         LAN+3NQ3pnR/zeCc8Zdo+ByejahDOcCqmcXfTUjNWoR9D8Eb6zcqKBEzbfjxNHqYaCiA
         OcnC6hRzu9J63Jskk/lcJL4KwjKb1danrvU1NgOqgdG+X9AiGko9V3Zvy8CA5L/wv4Jn
         KuDMUyBIKi5QrGbHTY4HDgafn+//nYuLGeZ3bvYEiKjOYRg+KbEBZEoiY1RCQt7TlvPB
         Do0Q==
X-Forwarded-Encrypted: i=1; AL+hErEPjeeywjWlxgIhJa7EFnjtWVdk2kl4wSW8l0TkoK84hWPvqZDYsIGPHwK50oAFUzEEjaSiK0Z/T5+0dDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zTzVh0bstP5PTs073kvzpqpAKYtWdpMT2mKD41LKjfPPmvHW4
	Osebew8/aIoIKik59fRDanC0WUlInntAG7kLFI78yLF8DYiVc6wHJxSC
X-Gm-Gg: AZFdTZcyp+g8UESZxHD10skfZUPQph9ZKKESw0G6clzM7gJILdRnPUelc69qyOh2Wp3
	mWcLL8i+WQlqM6jA+vBq/mix8S9Nb2s1/MRpXrgOepPgib7suqaqUtoml2lI7EvtAuLTZOCi4+q
	fkJMB8jW7HjdCAQkrWffPfvstGmiuKNg9THg58eL3cZPZsd/LkeuOx2SmY1Q6UqTGh22hlKE4Qv
	8VMOh/yq1CoGdotlsC7Rhi3kJso4fAwN80rL3AZ8zWv6YQ6Nu+Pc9xltE+wGNWQ/QCWdMwLpzNp
	2sWE+0ZGNeiEVQS87c7dP9pHVROBXs+CuRm56m4HzDXX+QLb80upFbpZ6beHcE9LCwhA1pHYnu3
	1RO+4ks6MpgnQ0fSmf44qOw9j8t8g+d/XKFhyuJpx4fWHBtliQow0lraSer5TgBhQ/dBZpUoxnJ
	KK32URaTcASchvgStqqJDBeAImIXhi97IPIuizEFikfiEXuFjI/1nEDlvM46/zhhY+l3Wjd96Wn
	A0Po0Gm58JMlmK6AubJ7U0gwLhCZMTOlEzUbIQPiBTdk8m1R91ONWyx1TNd0baRT7qOzkDv7fsY
	AqZtaI4+ShlCX9OTi0ImQ8uhTU/GcdJFNtfj1LREYyVqCTvPXE65H6palOLVUzpQ7fDAifmWaog
	fzMsPz/L/vq3/ukejNCzMtKnvuTyk1jwSVj32R5J2L2as/RpNPJl5e/0=
X-Received: by 2002:a05:6808:c234:b0:57f:a59:3db5 with SMTP id 5614622812f47-57fe9a6e78amr5818269b6e.14.1797174308200;
        Sun, 13 Dec 2026 07:05:08 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4013333b6e.1.2026.12.13.07.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:05:07 -0800 (PST)
Date: Sun, 13 Dec 2026 16:04:40 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests: ublk: test shmem zero copy with
 NEED_GET_DATA
Message-ID: <ax60CIIRVeiMUukT@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140605.955215aed5d442f4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213140605.955215aed5d442f4@gmail.com>

On Sun, Dec 13, 2026 at 09:06:05AM -0500, Peter Graham wrote:
> +if ! _have_program fio; then
> +	echo "SKIP: fio not available"
> +	_cleanup_test
> +	_show_result "$TID" "$UBLK_SKIP_CODE"
> +fi

The EXIT trap cleans up everything, so the skip branches can just
'exit "$UBLK_SKIP_CODE"' after the echo, as test_shmemzc_01.sh does.

> +	flags=$("${UBLK_PROG}" list -n "${dev_id}" | awk '/flags 0x/ {
> +		for (i = 1; i <= NF; i++)
> +			if ($i == "flags") { print $(i + 1); exit }
> +	}')

Please make it a helper in test_common.sh, next to
_get_ublk_dev_state():

	_get_ublk_dev_flags() {
		${UBLK_PROG} list -n "$1" | grep "flags" | awk '{print $9}'
	}

Otherwise looks fine. The test fails without patch 1 and passes with it
here.

Thanks,
Ming
