Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070494;
	b=FStv3jVxQZsmSufqUPcmc3wduDjllkuINPr9I1/eTqg+/TkwWXCCp5Tsd+SPGZO8nQnU
	 Y5FBiCMrpQCVRJ7A4ImugWP9Q2QQ7TnikZ17swG48i09zdV5+dnhZSVXGDe3eLY8gFUcf
	 R0EIkCc82o3FW5kN77hCqCJOWw7GDkDMnmSTtrGqYrcSMOkKRIKuxeUj/Lxl35OfqhO+G
	 9DpQNDWX2ER4sdjhavg1hX1vyo3T6KN/7RwpWW5yDiSBwrnbBJvnxoYuiuzzdn+j63zKY
	 TotjZkLoSIIG4uM5DdYnsNFfexZR442jovZ3zzOtJaKAI+Z23wgcuKRscNlPWCA50pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070494;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=gl3oR54YcBbg3AevgUInh6eoKbyKL0XG0T7nVKOzRE8=;
	b=gooBrGmrqIs2AT1sCcTcSvXTtr7W5sL7PlEL2PSB+/fN3SJmGvBW+Cngce3VnW+YBleO
	 8weEn0lotKRwvESCrnowpj3OYTA6Fz1Obdx83MscPfET0npy4X9ENEx6swo9vmMGTBy7L
	 GCtl9UkKn/LqNYvswJUPjY6jOjRygI/0hQglWWurgJ4hOIZZ9IdEOTR9xQ/eAEN7rbXlA
	 fIz6qhuJdYCEk8L1WNCCZtYXTnB0WW3sdFEgGhOsec0KBEPfVzyIAVul6PbS2bqg/PsCw
	 9zJiLOLU74ityZgY5kopCYwFt6/61oLcL4kBdWMTo77LDiqYAOqLsEe2AfNOTmRLs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=b7ZN2FJB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0Z293kZj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E9C606A685;
	Mon, 30 Nov 2026 20:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E9C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=b7ZN2FJB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0Z293kZj
Date: Mon, 30 Nov 2026 20:28:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796070492;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gl3oR54YcBbg3AevgUInh6eoKbyKL0XG0T7nVKOzRE8=;
	b=b7ZN2FJB1gPez8lOrbHr56o1MNYrVOSSrgb4bzuWY1KxDrl3+ADlyHNwz1l5x+VaQ+jen7
	Jf3A/84tazJIoJIqkr1a7biRDgtV/rH7P9QWrDYog8HjEnLkZ7lBkL84u/ABnzaNzaKNZA
	YDRg/sSnp3nEwTiYDlVKdfZNWsIjsFpeLkgUnRXawLVaYMP3FdiNE2fe/RI0hpiQ8BZ5C7
	w2RaN2aHB2RIB4nn3uE3vGlGPm7p4FgMOtAKbujBearhaf7mZMn1FAi3wqnRqca79icrMR
	MmBX49Ix1q1f88tdWAqEn5TTlD+O1qbLQTOEBHZC9GXlgf0K25OaNDXx/c54PA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796070492;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gl3oR54YcBbg3AevgUInh6eoKbyKL0XG0T7nVKOzRE8=;
	b=0Z293kZjkNzYrHw3GcNi5k1JZOnuvSptFZbhPYko3YgSKaGowYL0E4VFmAdESOLg4s+Rns
	rx7XfsFW9lhDEWDA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] selftests: vDSO: vdso_test_abi: Also test ALARM clocks
Cc: linux@weissschuh.net, Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110-vdso-alarm-clocks-v3-1-8f3c0c5b5a11@weissschuh.net>
References: <20261110-vdso-alarm-clocks-v3-1-8f3c0c5b5a11@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607049085.1190409.126619379794532342.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     befb4225588c93796054be49dc589c20ad848ce5
Gitweb:        https://git.kernel.org/tip/befb4225588c93796054be49dc589c20ad8=
48ce5
Author:        Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
AuthorDate:    Tue, 10 Nov 2026 13:19:32=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 18:05:18 +01:00

selftests: vDSO: vdso_test_abi: Also test ALARM clocks

Extend the tests to also handle CLOCK_REALTIME_ALARM and
CLOCK_BOOTTIME_ALARM. These are currently not handled by the vDSO,
so will fall through to the system call and succeed.

The tests will become useful when the vDSO will start handling these
clocks in later patches.

[ tglx: Skip the tests when the syscall fallback returns -EINVAL, which
  	means that no RTC is available or posix timers are disabled in
  	Kconfig ]

Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261110-vdso-alarm-clocks-v3-1-8f3c0c5b5a11@w=
eissschuh.net
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/sel=
ftests/vDSO/vdso_test_abi.c
index b162a4b..b98ede0 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -126,7 +126,24 @@ static void vdso_test_clock_gettime(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[1],
 				      vdso_clock_name[clk_id]);
-	} else {
+		return;
+	}
+
+	switch (clk_id) {
+	case CLOCK_REALTIME_ALARM:
+	case CLOCK_BOOTTIME_ALARM:
+		/*
+		 * If no RTC device available or disabled in Kconfig
+		 * the syscall fallback returns -EINVAL.
+		 */
+		if (ret =3D=3D -EINVAL) {
+			ksft_test_result_skip("%s %s\n", name[1],
+					      vdso_clock_name[clk_id]);
+			return;
+		}
+
+		/* fallthrough; */
+	default:
 		ksft_test_result_fail("%s %s\n", name[1],
 				      vdso_clock_name[clk_id]);
 	}
@@ -261,7 +278,7 @@ static inline void vdso_test_clock(clockid_t clock_id)
 	vdso_test_clock_getres_time64(clock_id);
 }
=20
-#define VDSO_TEST_PLAN	38
+#define VDSO_TEST_PLAN	46
=20
 int main(int argc, char **argv)
 {
@@ -284,7 +301,9 @@ int main(int argc, char **argv)
 	vdso_test_gettimeofday();
=20
 	vdso_test_clock(CLOCK_REALTIME);
+	vdso_test_clock(CLOCK_REALTIME_ALARM);
 	vdso_test_clock(CLOCK_BOOTTIME);
+	vdso_test_clock(CLOCK_BOOTTIME_ALARM);
 	vdso_test_clock(CLOCK_TAI);
 	vdso_test_clock(CLOCK_REALTIME_COARSE);
 	vdso_test_clock(CLOCK_MONOTONIC);
