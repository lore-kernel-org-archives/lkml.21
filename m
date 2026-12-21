Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843596;
	b=lrqPSx9ui3lhMKDg5Xpwz8ik8lTJJDRZR9am6r2koqcoGqvPBHukghJoGDeDg+yIhOGp
	 IgOV1lV0CJ4htDEROVWAn/GegEzLTFWo4EAyIVCRkhes0OOkWeKGSHFx+2qvlfKFXfnRd
	 65bAgoZhQDGPAkZ7Pzk8U7gvbptTUjud+NjP4hqFPSkywRszZSaXuKUl8ZMQOLXWxvEbp
	 iIIH3IWayQIxZuA9Yojb/EFBTfEWI5nLOQsvdrrqVGsFyLnmGOTm5NFrdrc8/HBDE0dM9
	 ODhdA204sFXcXJsgi2rPg2x3RlhJ+4f+b8WoDge/ckYxtj8h6Ml7YfrLVqAWSRZV+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843596;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UehP0hl1VoqKCPuicOYu/Vv721F3cgv8KtaAHI4fknk=;
	b=seA/SpL6iR7EeHVfQo3AFE4MmkWuLguhOdj3/yqxkcDVB1R4NvtWQ9Cyu+7IIczAcVLq
	 IoW15ss7i4XKLbvczNatQ5eh/hdoN1/NZ8bzsyNomKZfRWQGgkXN6d4o1lWajZZ5DU6RP
	 XP8/p6DNhWNTVGkoi1ITLdOp8NvYetnBwYCTn0ElQ2bTGkaWq32gSh8Svd3aFmKqdnIdo
	 wke5LUpDJ8WMc0L50raNFFhGTeSdpC2UrMs32yMblbse6kxHnzWhezjGFHaT73mypKNWr
	 Q3sLC9UzcyLu82yTH6yYNa1TKKIM6LqiD6uz6fJGD7ju2xLUUXPd8EdWHU0jmMcVo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PMJ8eCen;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3DB606A335;
	Mon, 21 Dec 2026 08:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3DB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PMJ8eCen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843593; bh=UehP0hl1VoqKCPuicOYu/Vv721F3cgv8KtaAHI4fknk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMJ8eCena2/7AY2a9xZnpCQ2dI3xHY030fGJAarW4JHZnikNH+B+pYxFUdb+WDt+Z
	 09EDrIjLB8cuDXh1iIN66gODYXnKcoj0cUsKhLo8astiOCCcxnqZyYuGgH1ORnp9an
	 kVIj8xsA4ZbwQ1odI5aAB4CeTcrhKqH7Q5i6aQzY=
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id EF090C14; Mon, 21 Dec 2026 16:59:48 +0800
X-QQ-mid: xmsmtpt1797843588tc4uw9zva
Message-ID: <tencent_D10C27874083664C82217E5723007B2B0706@qq.com>
X-QQ-XMAILINFO: MOnz+xTS1+9i0PqINEHPEkjpY8KjOMz+Q2LbxAh7s1pTvHuZyYrePJYm/kcQNc
	 K90ju2XL4aWkDyJ3N/rRED6SptkzALcdBge78hmE7ceXIHXy6gY0KGBDuNggnCMcRzEgSOxSUS1j
	 4A6ej1+6G/uOr4l7uDH+/dRQ0m4/tYMovBZP8+Xkv6KeRVqXLAOe5/4+4MQIp06KFmSQBpZTZ4lD
	 pnmZBVpvyNVM0D+9qEZjfpWJABw9R/3eQHazGMaRsBTkbT1hOnndhtftel/GohLrBZmiFlFqlex2
	 bWWsmxnB5YZlCm5ZLAvERUsMfunot5jyIPlB6V4HKN70+9jHmNAxaBbKlSw7ebGLpOAhxLHnLLUv
	 AAbJL2elMKoT5IK4GKJX8EaZnvTkgj54eJSvQEsOpO2U5bGxXSqkMKKXv0tTruSYc/yv0Q9QWrmx
	 xYzjfgJ3eZ15BTBD1QVpnQbuY5cELboQKGH1VAFDzdIR2CVIrpt7cEO3IdXoQ59JWSaUQAwM5IeO
	 XsCcMjyWVO/+nPc7wKaL5Ys6ZDekwMmKO4lmyI3ElEfnAdTmkqMlm+4m5x8Qp/TEll3Mjgqz7elv
	 aqPkUHXQlU8VA7jpJ4vHOosmc/mVOxmNLF9soGapNclP8tgbuWJ8Br+0cMOWn3yzQ/pD3W2JHDkd
	 YFdgjL8UKLTPGAeESMMrxxh5NItaUsXlKfy0wACgWVypGpJ8NgAr7ipdJFelQag/wBl6htjSTwzz
	 kSr7KatT1XrDpt9hMkh2VjN13iht38wo5/d0pQLc7QYLPXDcGGvCpVlySpJ55qva9QoTvWQaLPct
	 Uql+TVzuWSkg7hYyQ0UJyR56eBA37oF15nopYGILphRax1GBAgVRbaGiHPdxHQMvqyj6Ppta42Dy
	 vglcrNIzx8sw27Zhk6iG3hYuM57GzZCgr5ZO7MHKCUClRjCB52um9QqM4h+l4M8IlpPiYVJBCGDf
	 M6HWZP7JZWNAqEQ+AQwvnszns612vqPkKgQ2/1RRwKHA7RrI98LTvUOk14X5Y8kbYPXHHIq+Jaxu
	 ILIJeSJMZ193JZC8gbHbXDv9CqXZ0i8LbDo7GQUOSvEuYwnbI/N6q3iH7zmZn6NwspamW8+TpIha
	 R5lHFFLL4rMIsnehs=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH net v2 2/3] seg6: enforce seg6_require_hmac on decapsulation without SRH
Date: Mon, 21 Dec 2026 16:59:45 +0800
X-OQ-MSGID: <20261221085945.389-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
References: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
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

When seg6_require_hmac is set to 1, a node must not decapsulate an SRv6
packet unless it carries a valid HMAC TLV. However, a packet without any
Routing Header was decapsulated without any check: the sysctl was only
consulted by seg6_hmac_validate_skb(), which was skipped when the SRH
pointer was NULL. Omitting the SRH therefore bypassed the mandatory HMAC
policy.

Make seg6_hmac_validate_skb() accept a NULL srh (no HMAC TLV can be
present) and call it unconditionally from decap_and_validate(). With
seg6_require_hmac > 0 this rejects all packets without a valid HMAC TLV,
including SRH-less packets and reduced encapsulation, at every decap
behavior that uses decap_and_validate(): End.DX2, End.DX4, End.DX6,
End.DT4, End.DT6 and End.DT46. With the default value 0 the previous
behaviour is preserved (no SRH is accepted), and -1 still ignores HMAC.

Update Documentation/networking/seg6-sysctl.rst to describe the new
meaning of the sysctl.

Note that the RFC 8986 End flavors path does not need a separate check:
SEG6_LOCAL_PKTINFO_NOHDR has no entry in flv8986_act_tbl, so it already
reaches the default drop.

This fix was developed with AI assistance (DeepSeek
deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
reproducer and the initial patch, and the human submitter reviewed,
built it and ran the A/B/C/D/E/F reproducer plus the SRv6 selftests on
v7.4-rc7.  Reproducing the issue does not require any kernel modification.

Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 Documentation/networking/seg6-sysctl.rst | 3 ++-
 net/ipv6/seg6_hmac.c                     | 2 +-
 net/ipv6/seg6_local.c                    | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/seg6-sysctl.rst b/Documentation/networking/seg6-sysctl.rst
index 1b6af4779..7fade1ea5 100644
--- a/Documentation/networking/seg6-sysctl.rst
+++ b/Documentation/networking/seg6-sysctl.rst
@@ -21,7 +21,8 @@ seg6_require_hmac - INTEGER
 
 	* -1 - Ignore HMAC field
 	* 0 - Accept SR packets without HMAC, validate SR packets with HMAC
-	* 1 - Drop SR packets without HMAC, validate SR packets with HMAC
+	* 1 - Drop packets without a valid HMAC TLV (including packets
+	      without an SRH) and validate SR packets with HMAC
 
 	Default is 0.
 
diff --git a/net/ipv6/seg6_hmac.c b/net/ipv6/seg6_hmac.c
index bd2704d4c..ec20c5cb8 100644
--- a/net/ipv6/seg6_hmac.c
+++ b/net/ipv6/seg6_hmac.c
@@ -186,7 +186,7 @@ bool seg6_hmac_validate_skb(struct sk_buff *skb, struct ipv6_sr_hdr *srh)
 	if (!idev)
 		return false;
 
-	tlv = seg6_get_tlv_hmac(srh);
+	tlv = srh ? seg6_get_tlv_hmac(srh) : NULL;
 
 	require_hmac = READ_ONCE(idev->cnf.seg6_require_hmac);
 	/* mandatory check but no tlv */
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index b76e98eff..1124d34a9 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -262,7 +262,7 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
 		return false;
 
 #ifdef CONFIG_IPV6_SEG6_HMAC
-	if (srh && !seg6_hmac_validate_skb(skb, srh))
+	if (!seg6_hmac_validate_skb(skb, srh))
 		return false;
 #endif
 

