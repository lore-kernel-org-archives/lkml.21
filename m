Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020989;
	b=2jl1gVcKwuw82k0kqTV0KX0j7ZLeg0+UYNmfwFVOpbf/R5FB7FtzzLiBiHuxkujPfWG1
	 RMaDW371zHpa5pc/esx76ODE8hgyfkEYFPiUCodUv3lHlUMTn8tlMwVkpNyfNfB2cmgrH
	 ze4ctiTiCby1zZRX84Yb1RlWS7Oguh1SQHez0fwhADnP29ECes3V4xcbK9B/wFue4PTUP
	 KGqBB7EFYepfNY+n6YssxLlg5ln75745u+DNtMTV5ss6plDfqwCwbMDDPCv7JIWwv9aK5
	 QfaE3etNRQIVHLf+bNo1JUVU3B62WpphghIg4wDE7ndoaZ1Yj3ExyqOCdO9yKxSeIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=s03Si6HfWFrMUVdXj8j1p9Nb4UJQ5XzlM7xnpkcfWONQDFqAqxKuSBX+SC7+xO/TsWFW
	 l6lha4AaqQO8C4yGlkNDYjqzpwAGxQTxx9ybF+y2zbgn4WdarGJ5Vr6PdavYrFYI3EkqU
	 xUjsb6C5sMKP2Gs/QzxaV/Z3Ifd7abKWwhVsNzh4cwFmUPVYopkReDffGRzCJJWHDTm+P
	 0Hq37V66lML2vJfTQO8fvsfZ7m/SnhPwokb1TGNQbwXi5j06xJop3KuAhl4zlQCKWriQi
	 iUSul+vC7e8/PTloTRWgLdJzITv1iTlxccISXf5E8Sj/hYjwf0RWmWL/YF6yGMR++Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53425606A698
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53425606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TA4rcLUI
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so14283649eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020988; x=1796625788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=TA4rcLUIuoJpVJmj0Val12fSI5qEiV1YNJDTxE9FgEDIbv/CHi+3FKYvHxVxO/xPIk
         fbsl/8yF3Q+gGB1BOd6i1YJlSeFLEkBxaUtHcPsW/cfNaY19lf3VTuZZFVdH19gu//7l
         GtdyDArBkHyKZx+qnw1AGneUsXsuf3IjQ9pXSpl9dGKDXKyQg5PLfwRAzT2OmIVFKi+Q
         ciw32/ScS4dmFzEOnRTIZhC4Dfs/s3y/j+PUcnMaPWEL0i3SyrMiLlm2bmw5lhWujphr
         v9Km6OgPxz6Cg4rfXDHYvX9ngM2vfmHqpbIyJ5roHJ+mFQNwfx300pH4+MxMY4rodRg1
         yomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020988; x=1796625788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=sWojGKLnkuTIZJ+wfutKZ/+nvCLUxJfsBt7fs7cf8H1vVCqRESjivYeoDYJXvpHelI
         M9z1h91frrr+qaefnagWa5Vvu/YhC0ZebZCuopZoTQ0+6PaK3CcFm5gLUz98BBMannZO
         KAfTzCBg0maBX8feHqS/Da1FN0JL+6/YHcBDG7Pkx7Vk9I7KumInOJ3fbGRTpZg3o4OR
         CfdGO+/Ag7W5A08uCh3xeetp52ep/BLYXDJnm4eD72KxkNC9egieD6QvYbInSPeL9xZ9
         vzqSEBIbNVZfIth3WfmZzYP5FuDX2gsNHbXZdFdg5sSPamE4CesyHYE3xFwT3SDsNiTF
         uYWQ==
X-Forwarded-Encrypted: i=1; AL+hErEmhAD9qLk2Vw9882XC9T9j/oSC9Ln2LmWZ+hdz5kJEeGnOgmrM8lsJN3gSDCvrvgHdI07A/jITMnVsMTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fQX9eQz8eIIrTDwsSSfO9KtnZPjaaeoIve6wCg+LDUgSsOq/S
	rvkwqYWTAZzdOOwrIlAZ2tc9pix8U0CynmpQtPdU6RQ6xEaPCTXnjCUv0P7qdZ103j2/+5pGzNt
	aR2skWJg=
X-Gm-Gg: AZFdTZeZ7+TMEyUQ14QvBioOB674XKDbaBVYeZSHYJ594Nn8FJQMLDAmjtTttWkpR4R
	JXWlx24j4rwEjvndqd9kFwJuAIz6mblcugtYGMTgNzZHAsxelo8OTBfcB6rT0pwVy8YjUsEBu+U
	UhlF0RAzItaRfh6QA48kdfv8/nrbS28siC7l7TlEbpkincesV+zLODrmIbvu1tybPZA/2nklt+h
	zg9ir6MPk6GgMh0AG0QYEwXW40EyUrXirS/+6eL6oSDOzf75+oPu/hYmj7GV75yExa0fFfzcUU/
	svJRSKtev+NLuZ9O5aI49M0SK/TfwVInt8OaeiM7x1NmwPjfqlBaY3Ldp/g2tElvFNXBr+n4wma
	uAgVlI8oU0zuFhxER9dqDmA8hIjilNQ47Si9poDsx6dI6Aw9sithmmV5VpF08Ph5jhBSA/d9zCB
	b6+jeG0h097l7T15LGUFj3AM1eURrOTPYcCi9OK8W77ZerdWOHXkpodpZcsgnyPlPb0Wjajm3Bh
	hm5jlaGSWVqqwHiAsqxWAWHCuH7nNETcFEiu2e9xZrbxAPT2D1hnCbzj4aiP2Fhql7rkRl6xQW3
	4aRohYl3434GTS+bE3q+3FsSUVP6tiSLE0YQ897j6N5c2qPV3o62rIvWAz6Ouu5NTdNou07QsBL
	gvp+Nj7zJzQT9Bo/A9GFCxBZnWRlvJuSCAMT1dWfSg1dOzSuI
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr28510107eec.0.1796020988533;
        Sun, 29 Nov 2026 22:43:08 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:07 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 30 Nov 2026 06:42:47 +0000
Message-ID: <20261130064249.1874523-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
