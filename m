Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172325;
	b=ekKnykntp1CRv+A9R00e8xuvUvGNi7zDwJxurSOdSZP/O5Gu444jQixpxTk8xPuzZoiq
	 a6m67Gs0y7Lm5iRGXgk+dBiC6Ur/VB9TTRrDD5ntyPFShU4Duy/hedvED9VtYju5nmsMx
	 L723XAiZi1UELsw/nPW9I7/uiOIib+3HWYXvzOh/CRdS5RF1Dgtes4+kT0y/dELlhR9WK
	 ARDGycjuJgKfazrYKsSCj6pPN/hKOt/mOdXu2wxQ8AY7UBq4OekFU3Cse2FP0odiCLdlt
	 XtBKFAC5g0P8REYubfUGVwVjXhI4cizTYiYgHqtdE7wW+JUJ6BjDGBIQSndE5ryTVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
	b=4ztetWoxDW+DlcWqzvK2jsGktDbqRYvltxz/kahAv0j3gCmndnQMMUkE+XjbY/b3qFij
	 S4wP3t8SqX83od1kI3MoDJFwlRVqDWWSQsFUw2jbB7cxqjUHjYsA29w1xREBbdXkullKu
	 UiF8du6o6kI3ebJ+h6Y5AyS1N6FKKywiCVAbhwBQ1sEBemMfLQJlP+661NfEyFE2MtOiM
	 dIwS1NdI/fC4dVfT70YM9VylG0l9ruQ7SAB5JAA/HSfd129xQazzRz9wqcyLiVJYZ14hS
	 7434cbt7+pLwUkBc8rTHmF37NC8J8/UzN/bI6wGGU/I9/A1AMuY29I84+IYKkjoEZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9CB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRPo3860070
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1Q6RWyYNtAzL1y94CqfSLO
	enR9DbB5XeRL00MOSv0d0=; b=g0b+uXeg7zqLwIUTY61H44doBY82t0YMjgWw5E
	T+jsiCk4A1QpTRwUYkBHP5Iqm58cmmfU6QqJBmanAG5juV4oO/D3vKS+LJ4iTxq7
	gHINsNmKLX1YvGY/Vw4rsyUmEw8oGCUncf8tmKFoAO8ELZu672b8C8TGOMgex/O4
	zIGRlDzeoxL9pdp+B6197w6DXZO3/HHShYExf1XL3wU93sEIYa/58WGBwqv4bqq7
	QD8E/Rix8BRSjv3mGuXhug0Ab0rnnaliNuXVYM8Ig99XZIuORR2irLTOxMIujHNq
	vQbwSnKHipXLrUFf/cJxJc88k9SP1KV65istwYjYWjv6BaDA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdathh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so3890354c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172322; x=1797777122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=VddDBozvHZsShW+Bp+j2wrJuh/t/DW0Wac7TcPLUTZPETnck5udfHRaR4VpoDYljnG
         Viyar/eLvg2n6PEonDagSyAHghe0D3NmVRItu/pIjH+1bt6j3nQ35eUubUQyOh/2sVMs
         znf9qyuaVTLasIpAKgHc4emcmnYiRp7/VAaXy/Qc1PmomdcqVfcBR5Fs5Oq3mKyVTqcg
         9UPZPTNf4jbfZEG/yoyvz7gw1fExXGhbm9pBRM8O1Z+T5/ctuNOOzdvc4EmhkEbF6Kdm
         vInMfbWh4hx3i8iB+joMIwvdCpARqnbZnTFxknd9SP8moUOM2zMmZ3gPeG6u50jHgFVE
         6DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172322; x=1797777122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=skd8v1CSVQ6jq2Sam7r//FuxjbjH6jnDnpiK14mN78+zT5xYzmAFFYHQEsi7BZPd1p
         etWUhsTza/J9DXg1iP9DyuwWzGbSp9aLjkGZlpXUwpr9lCXivTyNHaJkkYAM9JtUnze4
         /xqvj68o0X5cI2sNskR2xqPUIIBJesEHo+OBsI9Kuyh9EazUCTOSEAJSmm/kqgdB9Fsu
         XSS2jkT+P0jwcOqh3Jc1AyhX4WftqV8/oUWmU1lL60RX6qi5wgRkRSNAwmHwjR25Y/H0
         Q8SHqiRVNwB2bBIkUx/EHp8aH0Gfzlt4HnNzrsoOqUhP2qOSMCVU61peNn2Fc+3+s5rd
         rkxQ==
X-Forwarded-Encrypted: i=1; AL+hErEuuUYUOzk13ZANRdUKCaulwQB+zuSqzMB50giXImJJMbel+4J5MdMx4cjUP/wh2jOI+khVnEshe9Et+8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eObEr0nQAcPNhj3pcxcavKzfGxERegh//+nwModtGitJd21LH
	/hLDgNPU2l2wI5Ap8zDmMirHQP2zqwCNcmNnhWI7sArTg3NWPlRH485qj+344IbxnNTXslL3QGY
	bMtU6Q0B1dZQqv3Qwg4L0EIbG0ltWqKPmhs2YC8AVkV2p2mlR1D13DFkaKUZc3DSFnp4=
X-Gm-Gg: AZFdTZehO54Gdy0ulBo1QELOdUx5V3rW1LzRfpNvV9AkjsuhfncXJNmiJ7BdeuP1EI9
	SXKtFQZE6qN7N6DWX7lIsPtzBjzUGN2EuHNnk1tBtSCjrw9Ol9YhlMRNWHo87HoIGuqWkZtI6nK
	c1ZUr0J1lSeUmXcppwfTzrzfgA8gLXhfc+QbOQ6bFDxdKGgTHik+ZwuVmQ7y/TkXh1qMPUOK3oB
	XzYJ8/LIrETgVUmsGNB6OfNL4Hh4GlYiXBdKerh7GqVAY4T64boobLcYMlMmBrin/HdgAIrxecy
	27QOPFxwF6rom8J9xSObIPuJNpS0cMS+f8qYga+MX2c/eYjur8Jl+8N9kL/sKBVPL3giqyj03Bk
	hzZlDzjqNspX8ES2CGX6QaFrVszUmePyYmk9J9CNoa+1A6YDh6NC1zy+EV4loSm+4ge/Rl9ddLE
	6CPmQV8i9/umH1k4wbx8hiLCqUL0mMYd5/eyOEKDJxnfg=
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288201c88.8.1797172322284;
        Sun, 13 Dec 2026 06:32:02 -0800 (PST)
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288177c88.8.1797172321744;
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm14811979c88.0.2026.12.13.06.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
Date: Sun, 13 Dec 2026 22:31:51 +0800
Message-ID: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfX57KYlNbAvG/1
 lKCdjcG680WlQEjwMFZW0GCIh2fB+H2Kq8AOucFkOCv0pnGFQ9FTWdeqLdHMDvREX86aO/jmzCh
 rc6JikJ5zpWBRsSXam9nVMfUqotjwZ4Nt1sxwrJ7HqvoTGXRtiOxJcL8FZIXRP1WtO9aKtEZxlK
 b3cHVj5poN3SPFdstugTSUoq2ZArfDRWkJ9nm9nPEuOvzaLjDq824ZUTgPzf6A1MLwY1MdoCPpL
 yQF2fJ1Un/uDYFywFGI349BTnbQ4wpaorhf8jLihL7xVpP6mPE3WHST6XJLpaNJllReGlcefV10
 R3vB+cvZa2xv7XyCdOaOys3qQza8JTlcQvt45r0OF/LG4SMpn410XHFme5bqIij5n3tfaXpEylK
 PmtXUe/U/nr8Jy/dLftVB6RSKj5rAQTPvrPEYaM8dPTliY6ltUHq/YCsXwZybFWqnbEDyaiif1o
 bafW0JopPQjsbF35xKw==
X-Proofpoint-ORIG-GUID: iJDcXvPjlzBgNpDRsRMNpy82ngTKHfWX
X-Proofpoint-GUID: iJDcXvPjlzBgNpDRsRMNpy82ngTKHfWX
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1eac63 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BeaDG398AyGL3gxsSecA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfX32e/+Dd5qHp3
 618Hqe2MO7C4gw2Z0yrknGlAjyaZMkZlCGh67YP1xWnE0ckO4R4iaYgNncra6d0bYIcVL42oqgM
 zqzHpFph94q/yMbMpcetcb7ChLGrakI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130056

Until rpmhpd's sync_state every vote is clamped to the highest corner,
for both the active and the sleep set, so that hardware the bootloader
left running keeps the rail level it needs until its driver takes over.
Nothing the bootloader leaves behind runs on the NSP rail. Its only
consumer is the CDSP, which Linux boots itself, so the clamp protects
nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
is pinned at its top corner until sync_state.

On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
This happens either because a consumer of rpmhpd has no driver and
sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
aa00000.video-codec never probes), or because the CDSP is booted early
from the initramfs. The CDSP reaches "running" and announces its glink
channels, then stops servicing the apps side without raising a fatal or
watchdog interrupt:

  qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event response
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: failed to create endpoint
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: probe with driver qcom,fastrpc failed with error -12

The CDSP votes NSP through its own RSC, the same way the GMU votes the
GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
and gmxc before sync_state") excluded those rails from the clamp for the
same reason. Exclude nsp as well.

Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
never appears.

Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_state")
Cc: stable@vger.kernel.org
Reported-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Link: https://github.com/qualcomm/fastrpc/issues/434
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/rpmhpd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..ab0565bd1220 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *pd, unsigned int corner)
 	unsigned int peer_active_corner = 0, peer_sleep_corner = 0;
 	unsigned int peer_enabled_corner;
 
-	if (pd->state_synced || pd == &gfx || pd == &gmxc) {
+	if (pd->state_synced || pd == &gfx || pd == &gmxc || pd == &nsp) {
 		to_active_sleep(pd, corner, &this_active_corner, &this_sleep_corner);
 	} else {
 		/* Clamp to highest corner if sync_state hasn't happened */
-- 
2.47.3

