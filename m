Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992482;
	b=qLcbyXaRsgW4Aky9BeIs/3qLz1MBS1kaZtFuylOG+OtKDmNe643WbFtFrBHpa/UMDE6f
	 mfoX7Jbyz5BLYEW+YEtp0oYTnay3XowRNgj56f7nw2IpIQvK8v9Qxrxsgoie8cUvAZTjM
	 ZHMe5jhKjFjUqbcO+VCI+98waKkgxDUbAmi1Mr4gd8O4zIH2/iDx5t5AsKiA33nfNvMOB
	 /TCdC0q+CUTqUZ70PKtF8q38A5pC3vd4K4aRRHXXDQlZuYPcSCBK2AnnZsuS/olNXQ7SW
	 7TbOJiIjrjwx2VBgc1UUCeU64bYOfMpmCR2lVYweL5Tz4Zhapx03hI04jt1CF0VGi/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992482;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RLGa2lxm6hm5Wwmb2x+VPfdSnrTrC7IiQ0zH09VOexE=;
	b=Okhcs2rnWRUvNMFN6ORjnQ12SqatT7JlnJBp9LpHmmmxGGP42403HOCB6bJ9CmlF/EOX
	 UmCiDyTFpBSzYilyxpkvENmmxitxlrO0QKXfMsMbD6ZCoWiVWfO0PpA03jfj1RKT7QNuf
	 kq/frafzW0tKkg1TumRafqyG0iMR/1om4+Iag9DQCy9K6cM5RWZffwLL9/UtUBzTGK8AC
	 J7RqPE1v5eComm5UgHG52tUTJTZxn9sEPF+s7QBaqgWbCMWbApYLfkwADqgJsegPEY+/N
	 wNiXK1nEgAWPDhLtuxqq6g6MI8oPuWAokc20rX4PmYFZhazezAC06ytEfNFwpabBmWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DeLpWzK+;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EE4606A333;
	Wed, 23 Dec 2026 02:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DeLpWzK+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992477; bh=RLGa2lxm6hm5Wwmb2x+VPfdSnrTrC7IiQ0zH09VOexE=;
	h=From:To:Cc:Subject:Date;
	b=DeLpWzK+UwURwtQWEa5XgvDDC24wAKHaqZgBd06wSALpHWfaI4+jaARy+FmRz+kdW
	 vzlDuF8zUNrY1X0c6j3WYHnvvic6ZbG7h7/0UzEiXxEjSHvdkOI2kojtDvG37PsDQh
	 WSn8WihEtL0yKR+5lLMAJF0mq9sgMnRpL49L39XQ=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 54897CF5; Wed, 23 Dec 2026 10:21:08 +0800
X-QQ-mid: xmsmtpt1797992468tpyho64zh
Message-ID: <tencent_5D6B154D4262F04B68202D55A772EEE8BA08@qq.com>
X-QQ-XMAILINFO: MvivV3k42cV+kHhkoKhGoNOIgX52Fs1qGb5XLK7DlJXjHyr3C4WO1v85hY2/5l
	 cSIcbNo1Q75sBLkiBB51ald127ty2Fra4+31DwhZzG1kjTEKB9YFnaq7DUx/6XsigYEU6uZvbbUx
	 f95deaU8K4yOvMUF9ZTmZs6qE70Cyiw/S3tnvWZrvCoj7ewQI6CDyblnP1GwWdBsgtPzYegz6/5H
	 QeRv2bFr77nDzhxe+sTTXHA5Eo9FZtTjGLB/+pcI0awA2IhJchX4wEjbfRNqHil57ywjFO0MGz/l
	 jkuVTdaClSvLLJWDRuyOuqa4TLfEC8Nud55bUSXUbZ3UYSy4056tLHMpYmAYqkAyPGfIBn+Q/jG0
	 1yOhHdANwiW49EgGNNP8kCpUVWW1vVylZRGmklUuvvhUIwM9b6iyl86wc6obhN7PY7YnHHGdw32+
	 L1sUqShBQQJnXKSAHNf/vlajHpYVqnx5feKfq0skVs0op3vpR9J4MTGjY01oQK7p91A4q5fN4Qa0
	 rxnjVV8my+Xoi0rSOz9GeKER1qNR0WJlvKOO8GTYbdBqTM3W/o50cO+3bdD6FhDPEn0rpRNRkDfy
	 GjlxbA8LBzpgNi3VZdUDg6cTJFTfIkYL9X0ptp1EYCAgubvt8JX1w5QIbuS/D9yTAgVvoUeghnzX
	 2pI0SrRrMcbM5jY60c7AUVDIvKgPoCyq9W/hQ4TKgXu+4ms6xEgOBc7a1AUjz1vFsocDB8gJCpLc
	 ro1QujXx7ZsKeMXD8amx10+ONdfbZWiXBr1+n3qJpZgun4RqYdqmWgqZLShQGKL6vBiByvlVKMys
	 i7TNR9ipWBYyPz8AXPy3Y9JusWf8PWFa2+D0dI+3dj5Q0RFmdJ7d2+XF9QfWO61ZhdcgvReG0zTB
	 UjCEE9/1Y2padcGA3/SG7+BrrBDsd+FGRxzllp9cd0MOuee7HgManAzari3Gn39d2wT27WMWfHdW
	 j6uUt+HqKjOYcXjCdjgg0FqmNiXxQfpiZiMW9mlcJed/yhRWLuBaq628MbHqKOkK1IKmno8RzK9F
	 upUSpwoTAnj3WuORDf76+k3V8VVMUTif5w6v/BzoDwGqfYAIy1UBHMUhiUNKRBKb5ThZVqO1e3rj
	 YnUoimiIXDKmwBAEDTxyjE8U4+Kw==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Jingyi Sun <1045704958@qq.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH net v2 0/3] net: avoid 32-bit overflow in IFA_CACHEINFO timestamps
Date: Wed, 23 Dec 2026 10:21:04 +0800
X-OQ-MSGID: <20261223022107.4618-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

Three call sites in IPv4/IPv6 (net/ipv4/devinet.c, net/ipv4/igmp.c, and
net/ipv6/addrconf.c) convert jiffies deltas to IFA_CACHEINFO hundredths
of seconds (100 Hz) using:

	(cstamp - INITIAL_JIFFIES) * 100UL / HZ

On 32-bit architectures, multiplying by 100UL before dividing by HZ
overflows 100x earlier than the 32-bit jiffies wrap (~11.9 hours at
HZ=1000, ~1.99 days at HZ=250, ~4.97 days at HZ=100).

This series widens the unsigned long delta to u64 before multiplying by
100 and divides via div_u64(..., HZ), preventing intermediate 32-bit
overflow while preserving the fixed hundredths-of-seconds uAPI unit on
all architectures (including Alpha where USER_HZ is 1024).

Changes since v1:
- Replace jiffies_to_clock_t() with div_u64((u64)(...) * 100, HZ) and
  include <linux/math64.h> so the uAPI timestamp unit stays fixed at
  100 Hz even on architectures where USER_HZ != 100 (such as Alpha).
- Split the single v1 patch into a 3-patch series (one per file and
  Fixes tag) as requested by Paolo Abeni.
- Add explicit discovery, validation, and testing details to each commit
  message per netdev guidelines.

v1: https://lore.kernel.org/netdev/tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com/

Jingyi Sun (3):
  ipv4: devinet: avoid 32-bit overflow in cstamp_delta()
  ipv4: igmp: avoid 32-bit overflow in inet_fill_ifmcaddr()
  ipv6: addrconf: avoid 32-bit overflow in cstamp_delta()

 net/ipv4/devinet.c  | 3 ++-
 net/ipv4/igmp.c     | 4 +++-
 net/ipv6/addrconf.c | 3 ++-
 3 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.43.0

