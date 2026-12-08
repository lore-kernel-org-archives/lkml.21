Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701229;
	b=i1DtWAxOFr2t8DvY2RypOMTJnEhxjUvPt5AivXxzOiqDtTBeWX/Yy0/QF0SoAFUc227G
	 vumySthP3Y0px+9qTJ4RAqfNWrQ/C0Izo4tc07eR/XwDfsr0lFxIIrWYInAvrpp9v2/FE
	 f+5J2b+l9yaRkE5QOH1fgTrL3VwPGnwPbANS5Ez1IT/n5AzK27UTnmL36zNouPiqankva
	 NlElXW67qDWz2ofNH8c5mYlDuSrjpZzUNcv+P1+1NpSwikC+/vU6lMVi954hstj11mC3v
	 W931NslgYVKtjqLGI4TfcYVJhO2ryY47lXeRva2xMXVdb94k1c7r91XR/vYNL8i7i4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
	b=ztDHuXRCBu6RATqGHXG9HN6fRJsm6jnQ/uGQSsYU/z4irHh7ya5Z8afUeEOXIUa7tO7M
	 4J/YaNcf/xI/zQfah4XOPGLOdsIoiuv44HoS8e5o2DWi22V3+pvgGbfPcS4C8klxGLtpo
	 TITT5L0B9mJrkKgyLoJUbuYv4rwWev5ZDdO8Hw2HlC2+q5aHb6j/jLmU+Syi34yaNfB55
	 h4bJfm1LucP/Z24DOO6RBQHovJproCX0Bd7YQgr1mIALi5lfGxcUyX0eePMtXZo9IDEMu
	 /r+7773qUAuJzEz7LSDB2+QVbRS9Da+D3VNpFcvPe5y1R8XkFDptsZCIpbOwbeFQ59Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/scmi70";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000AC606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000AC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/scmi70
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5356222a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701227; x=1797306027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=Y/scmi70dGy6eSFYXYwft8uADMZDrpbO0JRPkMIYxU5L7b4omckdrRTkgsI+BCMxKE
         TQI2Z+PSDelNLIQTQIE2R2z5SGJrKl/41SoMJ1D46r104+EdIjxKesQQ4evrHa3e0t9H
         +USdem5jEEMtkA6xY+UR4lM2UilW67EzTXoQtmJMbOFkhTniPX0qsCFa2XQCF7hZGT4i
         RqOFkd4yGHqSDYKGcHDdIgjc9yxg52YaMqoUCx2AGPXSfGZOeLwiiukIjWVs8t1eRYKL
         cYi4F7lsBs9A/H+Jwb/QxCxRT0w4LQU5GMdFi7WTcQZrxccyaeIywhaDi0jSebubTCq0
         xuTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701227; x=1797306027;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=yK1a1pKmKmxddscdhE7ceF1aL5gWI3HM7dOyxNUBizY09H8vY644X6OmdZrsBcijNn
         JbiECjFWxX/sKo5LEIy461GXp5SUyjd+kIm7amE2PdHhnm8JIlv0xMlfw+oeeKlyohbJ
         lHxvzpYVa7Ar9t5JPIdbb8RxhJ1gBAzUOew0+FXIWYthWwr4hwci/F31e9IikvUWuGRb
         iA2VdHgmKOLE6g/dlN5EOei1AuO5ssOIeQpmKM8E9wFzBLrnQUCowW9p326hkks+q1q4
         PZ8nAX8L9EbphXeN8ipzjT5nvEHvj62aGTNsqrPwcVJcH7n8JZjUgSPunBZwxMjX24UZ
         pLug==
X-Forwarded-Encrypted: i=1; AL+hErFp2VUvg25G7XVU4e11RylbxgafEWi4kvE2QqN61RbaflJvbaCn1XU7pNHAWroERNbWezMb7VxnT1C+Xmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv+/DkmnXdWKwfoVoWTmjtAJHUhmdss3ZyXfsQV7CtGrvsY0Kr
	stb3D/VPkLEsGAG2VHzsoi2o3JJODBKLEpNK1hFwWq25F5WCVarZXVtF
X-Gm-Gg: AZFdTZePUAE6sDpIBkvJKGqg9h3hwop+oypkLLYmQgcXRwWtf/uHXZWovH2m+XQ0ioX
	mFBfN1kYi1RyublM4f5MOedf1+j0zsZ5RDqO5gK6bQa55T0OtJudRnAvbBOirkM5GFspNG/wkGr
	paNHbAxFFMGE9NmpJh6A0zdcqSvwOVthIfoQ81QVjhHWJriOkUp2iiH8MGfYuoFR4nkHSg52ZRg
	S8/iVPDbjFu01nv57o3MeR0gW+YbpM1zv94FQX0Ppah5ha8Fnhr8wq2edLgx688lWqDZ7Sd7BwS
	CcWRNOuqmcMxMXXjTkvvZ2jtNOi2VoMN8H+3ANN2XwnUaZ9CF+/wINnaH0F5IKY9bOnl4nwZp/w
	C5SfP5ZYXWiMs4JioAh4zZRzgRf8WRmJeupZ71KHpE4vYcc/Fg4MfHOM2KT4Jm7JiBEm4o7wfzK
	nDjAdpwwSiPYGVbQxo34EUSRH79AAi0WaIcJQmCXkPXXs8Xmy8+Z8zJVtTV3Uz15ck2QBqE5LTD
	eCKyodt0EcdNVtOGJ5wPuOVBQbeB5hMaLw19kJWBVvbItKGaaZpDTMbklrvgzSxu94Li1KCczaU
	yBBV9B4QFzxjytQCbOMQn0f/f4/4pgeiAfz4re2qoQJntdOOL4duXfVqfTVn2rfsrSdfCozfVg=
	=
X-Received: by 2002:a05:6402:458d:b0:6ba:92c3:fef7 with SMTP id 4fb4d7f45d1cf-6bcc0d6bdabmr6855205a12.19.1796701227490;
        Mon, 07 Dec 2026 19:40:27 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:25 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
Cc: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 5/5] selftests: net: add a test for ip6gretap and ip6erspan with VLAN tags
Date: Tue,  8 Dec 2026 06:40:06 +0300
Message-ID: <20261208034018.216108-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com> <20261201005941.1536429-6-littlesmilingcloud@gmail.com> <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Matthias,

Thanks for pointing this out. I followed your suggestion in v9 5/5
and extended l2_tos_ttl_inherit.sh. The existing cases cover unkeyed
ip6gretap. I kept the hop limit and traffic class checks for keyed
ip6gretap and ip6erspan, and added COS checks for erspan and
ip6erspan (v1 and v2), with IPv4 and IPv6 inside, with and without
a VLAN tag.

I reran the extended test on updated net-next d61ae230f2f0. All 72
existing checks passed on both the base and full v9 series. The base
passed 86/100, including four COS failures for IPv6 mirrored through
IPv4 erspan; the full series passed 100/100.

Thanks,
Anton
