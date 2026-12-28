Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465197;
	b=T9ys/n+CQqs4MHgDsQLzrdusatjohYuXc8A3XDa0HRlfvWKyesV8ouUMTs+8/lh+V3QQ
	 uHtR1K+YtGI7AaaxZClzBSjBH8LeCXvA0UYgZENdBcj/rR6CQ6GfPqEHW8X1kxNvCPoho
	 UOaGX51+RmM01BctWcotyNcAvsnnjiMiwxmLQq/wDVeeNiM/CWuYzOtba34WU9dTvYwDA
	 q9575Qbq8wniMEQAxH9YEabifPdixfkJ9khleaxmCs49tL2Vwx0jG9WOTlroeQaXikUch
	 eYqaxFZjCJBG7UMQWHNcM54SQeBPU9HQanB1+HKTPTdnarRMokBTNdaCWF22j2W8yIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
	b=UwSggny0lmEtr/4gcgXeNcDVs6VUHvefQX1XKkTUIj1K9IHYjObb81CKcrigUieWZmp4
	 yEpS0E3VvkWcslTv3wmbDkyOADuo7wRjfSByttWlwviQIcs4cdSIIhPhVDHZwdsko60IB
	 OgRzuGX05iz0UEjafezSyv/Se12S/fe1+adsfvQL4xvH0p4w0hCBYvgt08goHWvDF6Q4p
	 MC6Rdw4qqNHRJXXYpcg+soCa4Z8lKixvA2BZx6FYxSzvbEIWdK+WiqesMfsAA6SSeWPU/
	 UEteVj+ds+4AfwUG8Ut/i7TUP1J7PbZpn7g5ySmqyHRgzMZqFDkS4gVOZ0CqOgy3FeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xK5TMwwX;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046AA606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046AA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xK5TMwwX
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so521767a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465195; x=1799069995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
        b=xK5TMwwXdJh8G8JIO1hUW08Q6lTaB8SwBMVh/5CqeWXP/zJglQeYC4ebhBezyfUNSS
         3yRM53QM/ocEYeKHnbXytrEbTkaDlJV+9s7LTkDSeXHVmjxx+88hqEqlFA0wzh3wNqdG
         xALM5b/yXlgfmAdNZrouhyAuRk3LzCPgEeNcMLGJvUx2FTlgv1ygR34Dnnvxv7m+Z8vo
         pKxXu80gCViuTerwZ27hk3x1Efq1UoDMQZREJqor8ms43J3OikjY3PPUPRzwx/bFlegz
         1Lauogo1QJc4L/36JtXhnSjO4qy2+MzrLCIOgV+VDBOqXNBgW0GpxOlL8vEWlMoZaHDH
         Hh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465195; x=1799069995;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpSUwQM/P6K+V90oGWZKu9soZH1m+33C/8Sl0F8Hx0U=;
        b=gt6wHtIFpGlX+E3ag1OQasT1k/eDy5Kku6OwEPYnNOwRzFcvpxfyFHvUFvzyfH5oSr
         eKzYBAF1uwz57Fwn4MGydA0GQ9z753i2SLUy0c9PglIkjKlNugvpVemlmE4VviSiyT0X
         0fRC+IsUSULvQYwSBZpcrf23qsskISeQvFDe4KGsTH2BBVuNUhXGndtEvCLJtQanW9up
         lf1k2kX2wwhkvXIuFrMAxxmRT7OqJs5HOD8wNLSXaQ+XokoJECJMWMQ09m1685q2dhLB
         xWKyYePZxhJF4PCruxtCvxy9t9ZlR4UJ9Cn9TRTQxcFRak+/Iep09jIAwC96fd/R70ns
         n+Sg==
X-Forwarded-Encrypted: i=1; AL+hErHE6C2kVwZm8ZKn13F8+/cTL/HRafKEDh8oA2szeALvykNtukkdLj7qk25S33avUrECgUfHnhohMv4Jm1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRNkcKyp2MCK7bbPpd4uCUFFqZD5arBdgAkcyJ6yyEf8KBqtqK
	RK232qR18lsbsZ+djvwuAB/7o7ABP1skMJSOEozsmgNUy0WGfvHvSnppOP7gV+q1OQ==
X-Gm-Gg: AZFdTZenQ8awByZyHv+oxjFZre3ZPfkrCrx7H3I1nCJcy/2H0BI3CZGD4iuIu8v0YpG
	BmdfgBDeg5/jEc/cxRwsnKDZ12mNzgvVSEK74/LBdjd5gPe5J61gNFiWvKP1rxjVsO1sm5aB605
	ZwY1ywk2lHEvwFfSKQZAh5yiq48zL52GvDVbkb9EwqqfaX++NKWPmPwnlhEHmGdNpD5p5eRRef/
	MjBtTGhg8o5Awf4h00trYjqPSWg9SI1ogmFBogmrlNr+/GoN8+kBEbzMlUuLnd8r6DaLbpLK5zD
	kbRJv3OgniZPFbJqjfzLrT4j6qNNhpyPA8/K2WrbxUHcsOsA0GB7iYqoR9VIsHVV+cq7n687RWd
	7xD9iviTn9xZLIHo5ReXYjJdqo0b1/ZzChfGRnxwUwoBx8TPNa0BdfA4bNuX98KWKS60alno/wT
	SEj/FK3yF2yl1GXN1kmMuuxPmBL0OMo1Kk99IxuokeUA6C8++Z7Jo/QNWnTHZshwwP6urdOJKDa
	WKt2ILahGnwiFdP7cydrjhX4mJqC99D8Pv0SPEFiJyoi4KhVvHgRQJM3D+S6EW3EkfAS/TxyZk2
	k0GBZoMhEqhn9b/RqMuE5INuTx4a4h5vY7cs+qU/jkAuDxe3FZGttxRtLFOfdKABmsAgh2nbnR4
	eyh5cZ78NzaPWjALEs7/QZQt9UTAYH4FPyPk/9fZ//TERlNRSuTyJvnETCNOLLAMBDajkPkYAm2
	oFJh1egcpgOorND0187Ce+u0BF2lDyktTG06G9GmbGa0GGqbrBSLHZAFe+aVBN4gcpZIkwv7yAF
	nyyDOQZ4gnkXKdu/hGDHi7VC1KDu99AyYx8oDXFwle7mej7O+9bIx1sPJ2fNvRRLmQRKRCpMmbm
	YzaL5FywUC0zRXCZbYqiV5sYX5oqfiD0xhJaSaFNl6a3uaTVOFln34jb95li2RZ/cmxcFv9TRfX
	Dx3F+4un/
X-Received: by 2002:a05:6402:916:b0:6d2:398c:34e7 with SMTP id 4fb4d7f45d1cf-6d2fef25edfmr10762872a12.15.1798465195360;
        Mon, 28 Dec 2026 05:39:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 0/2] wifi: mac80211: debugfs fixes
Date: Mon, 28 Dec 2026 14:39:49 +0100
Message-ID: <cover.1798465182.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Two fixes for when the debugfs directory of an interface is recreated.

Patch 1 is new. The review of v1 by Sashiko pointed at the error path.
With an hwsim changed to reject the first link of an AP, txpower,
user_power_level, ap_power_level and the driver's skip_beacons were gone
afterwards. With the patch they are still there.

I found the use-after-free in patch 2 while testing hardware restarts
with mac80211_hwsim and KASAN. These crash without the patch and are fine
with it: suspend with an AP MLD and then remove a link; a restart that
fails (I made hwsim do that) with a station connected; and the debugfs
"reset" file with a WPA2 AP, for the group key.

Ben Greear posted patches that clear the link and station pointers [1],
[2]. Patch 2 also covers the keys and stations that moved to a VLAN, and
the link directories and default key symlinks are still there after
resume.

I used Claude (Anthropic) to help write these patches.

v2:
 - patch 1: new
 - patch 2: add the default key symlinks again (Johannes)

v1: https://lore.kernel.org/r/20261222225302.1830374-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/20260312170026.285494-8-greearb@candelatech.com
[2] https://lore.kernel.org/r/20260312170026.285494-11-greearb@candelatech.com

Julius Bairaktaris (2):
  wifi: mac80211: restore debugfs files when adding links fails
  wifi: mac80211: fix debugfs use-after-free after interface removal

 net/mac80211/debugfs_netdev.c | 41 +++++++++++++++++++++++++++++++----
 net/mac80211/debugfs_sta.c    |  4 ++--
 net/mac80211/driver-ops.c     |  5 +++--
 net/mac80211/link.c           |  2 ++
 4 files changed, 44 insertions(+), 8 deletions(-)


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0

