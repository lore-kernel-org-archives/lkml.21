Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635782;
	b=QFM0nLVdXB0nU/C6a/cuy0BHMf26d2xfmEIc3EDUjq7TuI1CQHpemD/MmFbTwRneo1Vz
	 He5vntnAn8uzU1SZeWj2IU7Cf4bHCQlpwgesysfBE2EqkRSAZlmmFBjUiSzh6aS7XGli/
	 ITz2S86WGEIRwa2oJjNOmATHURc4OYl3bdxImGMcqtqZPSxQxpFoCzBprnlNgyxIWMg/H
	 3DX1zC9NUyYjQl87YJYthyqS+NzqLIRnuuXSs66YOVKNNukSmxPI8QIeiEW1mGxUtiwfw
	 5maR0qa7nFzHPOTk9poEmqvumgW6znLxWsfxX5U/5P8AFxYq9wQi4EMv9zBDAGYMGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Xa3PUW6SaTWsHk04ahJMsBrPWh+clKn3mZwOxNfchnk=;
	b=izO5eW2I5DQ+2G/ir/nGc+Ko14l2BWjdOHngVPaWQD7rhBe7k3f/HJsZOn20KcE7sISN
	 Bg9dM34YdlZDOoIycxyU83s6oG+dljC+HYV0XhHbhpUDh+0tImMBaCsNNDb5PPa5nBqOY
	 1wrGa/+UNYtvD3XaMwJawlb2ENU3JN4TdAe+ep6eU0rpxLBGr+baW2Eo5ni2hG+4N8eM1
	 IU9aH/jIETTX76SVNQygNtx8Eqz2EQaGqJC8yfUOIYNvx+/mp15PkuwlwqZozwwOU1Cor
	 VkPXduNTONUVKhJm6Tp8DxDGHEpFmU5pcELj6ElXTqS8o44bXQHnKHliiRGpqXQvvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec+EwKS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D004606A31F;
	Wed, 30 Dec 2026 13:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec+EwKS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52BD41F000DA;
	Wed, 30 Dec 2026 13:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635781;
	bh=Xa3PUW6SaTWsHk04ahJMsBrPWh+clKn3mZwOxNfchnk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ec+EwKS3cgbF8w2wcDbWcKGxzLkpElnyX6zS5uNeiZidwRtJQekwGTMAPXJG1CkQq
	 MtSSFzneVjnAM28GsR1JfUA77dQEwZqDre66uuvZ+Ckfh3FFgx/Ib4b7kuWDVFOZ3O
	 FNVt1p1LqA85BOS9bwaA4o7cTX9ClVG8TWLv6kxx5Uj7cozIDIvJPxofRSaQ0tUAQB
	 TspZXoEJFsZRvvwua3X6lov0FF/OnhN5We2n4r/y+FJnsVOuLEOO6FgrjPmXET29s2
	 wVMwhHkrcsSStaseX5wlz9wrXGwLbbYad+9M+h4DylFaEVhrqmRV65f+fh2ENr3snZ
	 3PwNwuBYDnA5w==
Date: Wed, 30 Dec 2026 07:03:00 -0600
From: Rob Herring <robh@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
	Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
	Christian Cortner <ccortner@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
	Adine Vikash <hello@adinetech.com>,
	=?iso-8859-1?Q?Lo=EFc?= Minier <loic.minier@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/8] mfd: qcom-pm8008: Add support for PM8010 over I2C
Message-ID: <20261230130300.GA3093703-robh@kernel.org>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 02:39:42PM +0530, Kamal Wadhwa wrote:
> Jishnu Prakash, the original author of this series, is no longer able to
> continue it upstream. I'm taking over as the submitter for v7 to carry it
> forward; thanks to Jishnu for all the work on the previous versions.
> 
> PM8010 is the next generation PMIC following PM8008 and has similar
> functionality, providing 7 LDOs that power camera sensors and associated
> hardware, with some differences from PM8008 LDOs. The series also adds
> support for skipping interrupt configurations which is needed to support
> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> Patch 1 adds the new compatible string for PM8010 over I2C
> 
> Patch 2 adds PM8010 LDO support
> 
> Patch 3 adds dt-binding macros for PM8010 regulator modes and updates
> documentation for supported modes
> 
> Patch 4 adds mode voting support for PM8010, which is not supported on PM8008
> 
> Patch 5 adds PM8010 support in the MFD driver
> 
> Patch 6 updates documentation to make interrupt configuration optional
> 
> Patch 7 updates the MFD driver to tolerate a missing interrupt
> 
> Patch 8 updates documentation to make vdd-l1-l2-supply conditional on
> LDO1/LDO2 use, needed for boards where those LDOs are unused
> 
> Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> ---
> Changes in v11:
> - dt-bindings: Add mode constants for PM8010 regulators (patch 3): fixed
>   trailer order - Krzysztof's Reviewed-by had landed after my
>   Signed-off-by in v10; moved it back above, per convention.
> - dt-bindings: Make interrupts optional (patch 6): re-added Krzysztof's
>   Reviewed-by, which was inadvertently dropped from v10 even though the
>   patch is unchanged since v9, when he gave it. Thanks to Krzysztof for
>   flagging the miss.
> - dt-bindings: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use (patch
>   8): changed Loïc's tag from Cc to Suggested-by, since he's the one who
>   proposed this exact fix (posted the diff himself) in reply to v9. Also
>   collected Krzysztof's Reviewed-by, given directly on this patch in
>   reply to v10.
> - Link to v10: https://patch.msgid.link/20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com
> 
> Changes in v10:
> - dt-bindings: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use (new
>   patch 8): some boards don't use LDO1/LDO2 and ground VIN_1_2 instead
>   of wiring it to a real rail, so there's nothing to put in
>   vdd-l1-l2-supply. Mirrors the existing interrupts/interrupt-controller
>   allOf: if/then already in this file: only require vdd-l1-l2-supply
>   when the regulators node actually declares ldo1 or ldo2.
> - Link to v9: https://patch.msgid.link/20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com
> 
> Changes in v9:
> - dt-bindings: Add mode constants for PM8010 regulators (patch 3):
>   collected Krzysztof's Reviewed-by.
> - dt-bindings: Make interrupts optional (patch 6): simplified the
>   allOf: if/then/else added in v8, as pointed out by Krzysztof:
>   - Dropped the explicit "required: - #interrupt-cells" in the then
>     branch; the common interrupt-controller.yaml meta-schema already
>     requires #interrupt-cells whenever interrupt-controller is
>     present, so restating it here was redundant.
>   - Dropped the oneOf of interrupts/interrupts-extended in the then
>     branch in favour of a plain "required: - interrupts"; dtschema's
>     interrupts fixup already treats a required interrupts as satisfied
>     by interrupts-extended too (verified this still passes dtbs_check
>     on all 7 in-tree qcom,pm8008 users, which all use
>     interrupts-extended), so the explicit oneOf wasn't needed.
>   - Reworded the commit message to explain the rationale for the
>     if/then/else (interrupts and interrupt-controller only make sense
>     together on this PMIC) instead of restating the diff.
> - Link to v8: https://patch.msgid.link/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com
> 
> Changes in v8:
> - dt-bindings: Make interrupts optional (patch 6): also disallow
>   "#interrupt-cells" in the else branch of the new allOf: if/then/else,
>   alongside interrupts, as pointed out by Sashiko. Without this, a node
>   that omits interrupt-controller could still declare #interrupt-cells
>   and incorrectly pass dtbs_check.
> - Link to v7: https://patch.msgid.link/20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com
> 
> Changes in v7:
> - Jishnu is no longer continuing this series; I've taken over as the
>   submitter.
> - Dropped the "mfd: qcom-pm8008: Drop GPIO support" patch (v6 patch 5):
>   it was already merged independently as commit 4a1d9b4fa4d9 ("mfd:
>   qcom-pm8008: Drop GPIO support"), so the series shrinks from 8 patches
>   to 7.
> - dt-bindings: Add mode constants for PM8010 regulators (now patch 3):
>   documented the meaning of the regulator-allowed-modes/regulator-initial-
>   mode enum values (0/1) and moved the new allOf: block to after
>   required:, as suggested by Krzysztof. Reworded the new header's comment
>   to clarify the constants apply only to the I2C-connected PM8010
>   (qcom,pm8010-i2c), as suggested by Sashiko.
> - regulator: Add mode voting support for PM8010 (now patch 4): corrected
>   the commit message, which incorrectly referred to a "status register" -
>   the driver only uses the mode control register (LDO_MODE_CTL1_REG), as
>   pointed out by Sashiko.
> - dt-bindings: Make interrupts optional (now patch 6): replaced the
>   dependencies: construct with an allOf: if/then/else, since dtschema's
>   implicit interrupts/interrupts-extended equivalence doesn't apply inside
>   dependencies:. Without this fix, dtbs_check would regress on every
>   in-tree qcom,pm8008 user, all of which use interrupts-extended, as
>   flagged by Sashiko. Dropped Rob's Acked-by from v6 since this changes
>   the schema's technical approach; would appreciate a re-review of this
>   patch.
> - mfd: Tolerate missing interrupt (now patch 7): updated the commit
>   message to mention that pm8008_no_irq_cells/pm8010_no_irq_cells also
>   skip the qpnp-temp-alarm cell when there is no parent IRQ, as pointed
>   out by Sashiko.
> - Link to v6: https://patch.msgid.link/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com
> 
> Changes in v6:
> - Rebased series to for-mfd-next tip, fixing merge conflicts from style changes
>   in of_device_id array in drivers/mfd/qcom-pm8008.c.
> - Made a binding patch to add mode macros for PM8010 regulators and documented
>   them, as suggested by Mark.
> - Updated mode voting support driver patch to use new PM8010 mode macros in
>   pm8010_regulator_of_map_mode().
> - Link to v5: https://patch.msgid.link/20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com
> 
> Changes in v5:
> - Corrected value of HPM threshold load currents for L1/L2 of PM8010.
> - Link to v4: https://patch.msgid.link/20261111-pm8010_i2c_support-v4-0-4549cab1c8e4@oss.qualcomm.com
> 
> Changes in v4:
> - Made following changes to address Konrad's comment to implement mode voting
>   through load currents set by consumers:
>   - Specified threshold current values for HPM for LDOs supporting mode setting.
>   - Implemented .get_optimum_mode callback in PM8010 regulator ops.
>   - Assigned PM8010 regulator ops only for LDOs supporting mode setting
>     (L1 and L2 of PM8010 right now).
> - Removed ops member from struct pm8008_match_data and in probe, checked
>   hpm_min_load_uA in place of removed ops to identify LDOs supporting mode
>   voting.
> - Link to v3: https://patch.msgid.link/20261030-pm8010_i2c_support-v3-0-995ed1ec7a72@oss.qualcomm.com
> 
> Changes in v3:
> - Updated commit message of mode support patch and added regulator ops in match
>   data as suggested by Guru.
> - Updated pm8010_regulator_get_mode() to read LDO_MODE_CTL1_REG instead of
>   LDO_STATUS1_REG as suggested by Sashiko.
> - Added NULL check for of_device_get_match_data() as suggested by Sashiko and
>   updated TYPE_PM8008 from 0 to 1 to avoid confusion with this function
>   returning 0.
> - Link to v2: https://patch.msgid.link/20261014-pm8010_i2c_support-v2-0-b395d2b3f668@oss.qualcomm.com
> 
> Changes in v2:
> - Simplified of_device_is_compatible() call in mode support patch as
>   suggested by sashiko.
> - Added a change to drop GPIO support in MFD driver as suggested by Konrad.
> - Replaced match_data parsing in probe in PM8010 MFD support patch with enum
>   identifier and switch() statement as suggested by Lee.
> - Moved interrupt configuration from probe into separate function in missing
>   interrupt support patch as suggested by Lee.
> - Added MFD cells for no-IRQ variants of PM8008/PM8010 and updated probe to
>   use them in missing interrupt support patch as suggested by sashiko.
> - Collected Rob's Acked-by tags on binding changes and Oleg's Tested-by tags
>   on regulator driver changes (not on MFD changes since some significant
>   changes are made in them now).
> - Link to v1: https://patch.msgid.link/20260918-pm8010_i2c_support-v1-0-de33d78fad9d@oss.qualcomm.com
> 
> To: Lee Jones <lee@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Guru Das Srinagesh <linux@gurudas.dev>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: mfd@lists.linux.dev
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> 
> ---
> Dhruvin Rajpura (1):
>       regulator: pm8008: Add mode voting support for PM8010
> 
> Jishnu Prakash (1):
>       dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators
> 
> Kamal Wadhwa (1):
>       dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use
> 
> Konrad Dybcio (5):
>       dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
>       regulator: pm8008: Add PM8010 support
>       mfd: qcom-pm8008: Add PM8010 support
>       dt-bindings: mfd: pm8008: Make interrupts optional
>       mfd: qcom-pm8008: Tolerate missing interrupt
> 
>  .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  73 +++++++-
>  drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
>  drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
>  .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
>  4 files changed, 402 insertions(+), 55 deletions(-)
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8

Why are you using a 2 week old linux-next especially as that one has 
broken DT schemas. You noticed that when running the checks, right?

Rob
