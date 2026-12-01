Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109155;
	b=HUk6ixFAEcs2VLS8bnRTzLqw+0oUz2lmu4HKxGfbTpzri4jR9hKTey7maT1BnIJMVMc5
	 e5PeNhR8WbqhjLRAtiO3AaglXRiQBSKbFSSJ9XubSU+Hxf6unT2ISnL/5fi/k9T1bnCxJ
	 oPQFO/G+yQ9nTBbhRpqR47Dlfz6aokZl3cZfZP3vqLXJagrseh84Wk2tl85otNBBVLxq1
	 mmMaYnRy2idYw9ji/wVDgbm36W12WrPBp4WIalUXcuKrhZD+uy3bFKZodvYF9aVIjSeNO
	 y33W5lrAWiTrXMfk0JRglWcLNXpvPkFKmzdJc+xTos6qHdwu8GhZcew168Se3S2tpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
	b=IttyXzo4pAiPGQoj033Kr86K+/OTJwGCtgzWkpddZTrTyET33nsYskoLOzDK6bg3ia1v
	 dSXMtCVAX+1PaGw4HEU6MUZ8ARKBbvczgCK8vvJMt8/W8T4OZUcaxmF7kc+K2Ff5vdxe8
	 IBfyDdtDX1P5gMEHmDKSZQ+ip/Ibriz9+Di4Tw+lC0gKY/hflHcU/aZhioN3VFg5mejy1
	 //LijjCWTxcxBcnpkO6lK94J8BWUmen+BIb7vf+IErxf4RLjkyewFhnkjN8SwUkP+8+30
	 SPwgRJS4nZthtJMMw/GmOhbyrZsV+RT2tJuB7hsFuOAttLJzd+76SK5QP2T+zC+bs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F8D606A691
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F8D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVDxuzOi
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c505994e5f5so177641266b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109147; x=1796713947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=aVDxuzOirOl7Ke3QEqoFrdkd/IBIOPmXygCr1TmZhiFa7QB8inlZb+ZjCwVHgTPmmt
         p4oqG0ytIj3sWhoQVcX+EFoYeYg1FrarbpcG++Tu/RQgTRjWQ0uP2FZ24DGXgc/tOznL
         sRDGOy+4Qkr1cygeokDG5kY6i8BDrLCnrI3iBiy32gjzVskuXRmutQQZ21ivvRmmTaJL
         OJut58OsuNp2/78XH1APl30FMgXp3gQMBDYazImUej7R/taWeA3UaKVD/cRpvZplfcIs
         9lKAf0jiIqxEZwZShWlSZu3VnjvfpVuA1kJDprrMhJAJ+WkI0HIk+hUF7Bs+eWPYOCKx
         4G0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109147; x=1796713947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCkeh/4SofD8/HNEqXbmQ4GFyT9+MwRxZtwqeib/gbU=;
        b=QzddtLJuZ+bhj46wBATN7hWzfdhfFwjpm4s6sN0goFsSSgnnsZSI8DCmO/mDdk9OVR
         qYdU6IPsiZazy8fegsUwhAA2omErP+vhDaXHGMHQYZeSr2HwiNki/qx8FsOB/UqPiD+f
         OvRGLHZPlW6SCa3zgkl+yU2QZkxNw1t4Vm/EuYEJvKCkfnpqxLHfEbktgQBAXi6vnsSN
         YNEemz7pA5gGPYskLNoZcnEpd0TrmMN3NoAxNQgnQ/Hd1xcM0m8ZujqYHjI8QxGnyxub
         qpWQCF0d4X79CfNREA3Hrr5TMOM28eHnFxSUB2nyYDaCcFwZE4pkrS0yZ/U/Tr/6RENd
         QgOQ==
X-Forwarded-Encrypted: i=1; AL+hErG9EOgsYLDbXrMbbzSBYbdcDrYBUNJKwcrrboW+jQvIz+gx2aO+hkF8oadltHG0C9JIj+5q5QJhOyysoNo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VuJT5yu2pgiNTVKS8aC+TaYAT157FXoRL/aRxxqQJD/uOLvdI
	yv4dZtJ0yNvJZ+MuuMY4XRfJwrV9yQ2pkcTzmsK+hUPgUmCxJ9KVWaxm
X-Gm-Gg: AZFdTZc5Nql1ysnFjjUMDf2twPqGWUbHr8fY5Wp6UuFBEMC54y0Z72puw2XseYMIv+s
	zEDCbw7TIB4RVXf/Z93KOLYLTDodhhesG26Q1qH10a6+YWTUV0xIrFPi2uKmdc+I/xY9/4O/6gK
	GrMWTcbbAnYLrq2zLdLbIx3LOHIITH56y+9leCAD81/DG858D7LxVKUpoOHq2Nq4JWaJVIbgTGo
	S4G4ZCiZZnzikRi05icCoIJ75wnwHTt0mTPTzp1Lk/hX0LnuHTbVE8n70xz9WYZRddp0PLWEKjT
	sKFGM8hkyZOt4lD1atnv4feCeQKWP3XkykGbNXZ1GL5jJ5EM0e/PhYtxjjjMELkKJs83QvWGGh7
	S7RZ61hIudmrZXXyPmRY6N7cCLSPdXH6isN7Md4K+odT6AHfbaA6n7VGc05KQ3NboiquErVvVL0
	ro1bzxvlYGv8Jx8WJHC0jLeZCIDBLXVMsslIraPtVOm62mmKOlaiOcG4n3NPOx5dKp+gE4FMfZy
	riQ3XCA/bYihrSWhpM1fkeQ47SGlI3m19o+djRCHQMuMgWKPjBGkXgtoAhW8GWy7Dl9GHHJQxFh
	Serea5OqpkEIK9xUUNmxK8FoEN4MpP0+bMpH2/kh/IU9/Ty+EqWZJfVsS9mylEnncijc7Q17
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2562803966b.4.1796109146531;
        Mon, 30 Nov 2026 23:12:26 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:25 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v8 1/2] selftests: net: veth: derive invalid-tx test value from kernel max
Date: Tue,  1 Dec 2026 08:12:05 +0100
Message-ID: <20261201071206.7311-2-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201071206.7311-1-emmaonana18@gmail.com>
References: <20261201071206.7311-1-emmaonana18@gmail.com>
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

The "setting invalid channels nr" check treats CPUS+1 (CPUS=`nproc`)
as an invalid tx count, but the kernel allows up to max_tx, for veth
that is num_possible_cpus(). On hosts where nproc < num_possible_cpus
(taskset/cpuset confinement, QEMU maxcpus slots, hotplug firmware),
the ethtool -L call succeeds and chk_channels() reports a false
failure. With failure propagation fixed, this fails the whole script.

Query the kernel-reported maximum with ethtool -l (the same parsing
idiom chk_channels() uses, first match) and attempt max+1, which is
invalid on every host.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
 tools/testing/selftests/net/veth.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index 9496b599d722c..bd0d19c49b7cd 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -569,7 +569,9 @@ fi
 ip netns exec $NS_DST ethtool -L veth$DST combined 2 2>/dev/null
 chk_channels "bad setting: combined channels" $DST $CUR_RX $CUR_TX
 
-ip netns exec $NS_DST ethtool -L veth$DST tx $((CPUS + 1)) 2>/dev/null
+MAX_TX=`ip netns exec $NS_DST ethtool -l veth$DST |\
+	grep TX: | head -n 1 | awk '{print $2}'`
+ip netns exec $NS_DST ethtool -L veth$DST tx $((MAX_TX + 1)) 2>/dev/null
 chk_channels "setting invalid channels nr" $DST $CUR_RX $CUR_TX
 
 if [ $CPUS -gt 1 ]; then
-- 
2.43.0

